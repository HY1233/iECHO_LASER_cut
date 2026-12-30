
#include <stdarg.h>  // va_list,va_start,va_end,va_args µÄ¶¨Òå 

#define INCLUDE_STRING
#ifdef INCLUDE_STRING
    #include <string.h> /* ÐèÓÃ ÄÚ´æ¿½±´ Óë ×Ö·û¿½±´ */
#endif

#ifdef KERNEL
    #define NOFLOAT
#endif

//#include "Cutter_str.h"	

#include <stdlib.h>  /*  atoi labs,abs º¯Êý */

#include "Display_cut.h"



#define DOUBLE_ZERO  (double)(1E-12)  /* ÒÔÇ°Îª -37 */
#define IS_DOUBLE_ZERO(D) (D <= DOUBLE_ZERO && D >= -DOUBLE_ZERO)



#define ZEROPAD 1               // Pad with zero	0x01
#define SIGN    2               // Unsigned/signed long 0x02
#define PLUS    4               // Show plus	  0x04
#define SPACE   8               // Space if plus, 0x08
#define LEFT    16              // Left justified 0x10
#define SPECIAL 32              // 0x20				0x20
#define LARGE   64              // Use 'ABCDEF' instead of 'abcdef'  0x40

#define abs(a)  ((a) < 0 ?  -(a) :(a))			/* ¾ø¶ÔÖµ */
#define is_digit(c) ((c) >= '0' && (c) <= '9')  /* Êý×Ö */
/////////////////////////////////////////////////////////////////////////////

//------------------------------------------------
extern void WritePortSCIB(char *data,int lenx);

//#define FLT_MAX_10_EXP     38
//#define DBL_MAX_10_EXP     308
//#define LDBL_MAX_10_EXP    308

//extern OS_EVENT *Str_Q;

static char *digits = "0123456789abcdefghijklmnopqrstuvwxyz";
static char *upper_digits = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
/*
static int is_space( int ch )
{
    return (unsigned long)(ch - 9) < 5u || ' ' == ch;  // ¿Õ¸ñ »ò ch < 14 Ôò·µ»Ø Õæ , ·ñÔò·µ»Ø ¼Ù 
}

static int atoi(char *str)  // ASICII TO int 
{
   int sign;
   int n;
   char *p = str;

   while (is_space(*p) ) p++;  // È¥³ý ¿Õ¸ñ Óë Ð¡ ÓÚ 14 µÄ×Ö·û 

   sign = ('-' == *p) ? -1 : 1;  // ·ûºÅÎ» 
   if ('+' == *p || '-' == *p) p++;   // ·ûºÅÔòÒÆ¶¯Ò»Î» 

   for (n = 0; is_digit(*p); p++)		// Êý×Ö, ·Ç 16 ½øÖÆ 
      n = 10 * n + (*p - '0');			// ¼ÆËãÊý×Ö ´óÐ¡ 

   return sign*n;
}
*/

static unsigned long strnlen(const char *s, int count)
{
    const char *sc;
    for (sc = s; *sc != '\0' && count--; ++sc);
    return sc - s;
}
#define MAX_DIGITS     15	// ¸ÄÎª 12Î», old--15


static int skip_atoi(const char **s)  /* ×Ü¿í¶ÈÖµ, ×Ö·ûÎ»Êý,  ÐèÌø¹ýµÄ Î»ÊýÖµ */ 
{
    int i = 0;
    while (is_digit(**s))
    {
        i = i*10 + *((*s)++) - '0';
    }
    return i;
}

//extern OS_MEM *pMem64,*pMem30,*pMem150,*pMem15;	  // ÄÚ´æ¿é
		                /*str, va_arg(args, void *), 16,      field_width, precision , flags(¸ñÊ½) */
// ×ª»»³É ¶ÔÓ¦ Êý×Ö µÄ ×Ö·û´® , size Îª ×¼±¸µÄ ×Ö·û Î» ÖÃ Êý , size ×î´ó = 25 
static char * number(char *str, long num,  int base, int size, int precision, int type)
{
    char c, sign;	// [MAX_DIGITS+5];	// old= 66 Î», ×î´ó 30 Î» 
    char *dig = digits;			/* Ð¡Ð´×ÖÄ¸×é */ 
    int i;
	char tmp[30] ;
  //	CPU_INT08U os_err;
	

	//------------------------------------------
    if (type & LARGE)  dig = upper_digits;	/* ´óÐ´ ×ÖÄ¸×é */
    if (type & LEFT) type &= ~ZEROPAD;		/* ×ó¶ÔÆë */ 
    if (base < 2 || base > 36) return 0;	/* <2 >36 ³ö´íÔò ·µ»Ø 0, ±íÊ¾ ÎÞ×ª»» */ 
	if (size > 25)	size = 25;		// added by wuyj 2017.6.2
    c = (type & ZEROPAD) ? '0' : ' ';	/* Ìî³ä ×Ö·û */ 
    sign = 0;
    if (type & SIGN)	// ´ø·ûºÅ 
    {
        if (num < 0) 	// ´ø ¸ººÅ 
        {
            sign = '-';
            num = -num;
            size--;
        }
        else if (type & PLUS)	// ´øÕý ºÅ  
        {
            sign = '+';
            size--;
        }
        else if (type & SPACE)	// ÒÔ¿Õ¸ñ 
        {
            sign = ' ';
            size--;
        }
    }

    if (type & SPECIAL)		// ÌØÊâ 
    {
        if (16 == base)		// ³ß´ç Ëõ 2
            size -= 2;
        else if (8 == base)  // ³ß´ç Ëõ 1
            size--;
    }

    i = 0;

	//---- Êý×Ö ½âÂë µ½ tmp ÖÐ, µ¹Ðò -------------------
    if (0 == num)   // ±äÁ¿ Îª 0 
    {
        tmp[i++] = '0';
    }
    else
    {
        while (num != 0)	/* ×î¶à 15 Î»,   ½« num ×ª»» Îª ¶ÔÓ¦ ½øÖÆ ×Ö·û´®  ×é */
        {
            tmp[i++] = dig[((unsigned long) num) % (unsigned) base];  /* ´ÓµÍÎ»¿ªÊ¼, base=16 Ê±±íÊ¾Îª 16 ½øÖÆ */ 
            num = ((unsigned long) num) / (unsigned) base;
			if(i >= MAX_DIGITS)	break;	// added by wuyj,  
        }
    }

	//-----------------------------------------
    if (i > precision) precision = i;  // ½«×îÐ¡¾«¶ÈÉèÎª i 
    size -= precision;
    if (!(type & (ZEROPAD | LEFT)))		// ·Ç 0 Óë×ó¶ÔÆë,  ÒÔÏàÓ¦×Ö·û Ìî³ä 
    {
        while(size-- > 0) *str++ = ' ';
    }
    if (sign) *str++ = sign;  // ·ûºÅ Î»ËÍÈë str

    if (type & SPECIAL)  // ÌØÊâ 
    {
        if (8 == base)	// 8 ½øÖÆ Ìî 'O'
        {
            *str++ = '0';
        }
        else if (16 == base)	// 16 ½øÖÆ Ìî"0x"
        {
            *str++ = '0';
            *str++ = digits[33];
        }
    }

    if(!(type & LEFT)) // ·Ç×ó¶ÔÆë 
    {
        while(size-- > 0) *str++ = c;
    }
    while(i < precision--) *str++ = '0'; /* ¾«¶ÈÎ» ÒÔ 0 Ìî³ä */ 

    while(i-- > 0) *str++ = tmp[i]; 	/* µßµ¹ tmp  */ 

    while(size-- > 0) *str++ = ' ';     /* ÒÔ ¿Õ¸ñ Ìî³ä */ 

    return str;
}

#ifndef NOFLOAT
static char * ftoaE(char* pchBuffer, int dppos, double value) //dppos ÊÇÎ»Êý  // ¸¡µã¿ÆÑ§¼ÆËã·¨ ,dppos=17 ,
{  // dppos ¿ÉÄÜ <=0 
	int i;
    double roundingValue = 0.5;
    int roundingPos = dppos;
    double temp = value;
    int exp = 0;    // Exponent value
    char * pch = pchBuffer;
    if(0 == pchBuffer) return 0;
    // Process value sign  ·ûºÅÎ» , È»ºó×ªÎª ÕýÊý 
    if (value < 0.0)
    {
        value = -value;
        *pchBuffer++ = '-';
    }
    else
    {
        *pchBuffer++ = '+';
    }

    // Round value and get exponent
    if(!IS_DOUBLE_ZERO(value))  /*if (value != 0.0)*/
    {
        // È¡Ö¸Êý,  Get exponent of unrounded value for rounding
        temp = value;
        exp = 0;   //  Ö¸Êý (Õý ¸º±íÊ¾) 
        while(temp < 1.0)	// ³Ë 10 Ö±µ½ >= 1.0
        {
            temp *= 10.0;
            exp--; if( exp< -40)  break;
        }
        while(temp >= 10.0) // ³ËÒÔ 0.1 Ö±µ½ <1.0
        {
            temp *= 0.1;
            exp++; if(exp> 40) break;
        }

        // Round value 4 Éá 5 Èë
        if(dppos < 0) roundingPos = 0;  // roundingPos Ö»ÄÜ >=0 
        
        for( i = (roundingPos - exp); i > 0; i--)  // ×î¶à 17 Î» 
        {
            roundingValue *= 0.1;  // ÒÔbase = 0.5 ³Ë 0.1 
        }
        value += roundingValue;  // 4 Éá 5 Èë 

        // Get exponent of rounded value and limit value to 9.999...1.000
        exp = 0;   // ÖØÐÂ¼ÆËã Ö¸ÊýÖµ 
        while(value < 1.0)  // Éá µ½ 9.999~1.000 Ö®¼ä 
        {
            value *= 10.0;
            exp--;
        }
        while(value >= 10.0)
        {
            value *= 0.1;
            exp++;
        }
    }

    // Compose mantissa output string Êä³ö×Ö·û´®×é³ÉµÄÎ²Êý
    for (i = ((dppos < 0) ? 1 : (dppos + 1) - 1); i >= 0; i--) //i ´Ó0 »ò ddpos ¿ªÊ¼,  dppos<0 ÒÔ 1 ±íÊ¾
    {
        // Output digit
        int digit = (int)value % 10;
        *pchBuffer++ = (char)(digit + '0');

        // Output decimal point
        if (i == dppos) *pchBuffer++ = '.';  // ²åÈëÐ¡Êýµã 

        value = (value - (double)digit) * 10.0;
    }

    // Compose exponent output string
    *pchBuffer++ = 'E';
    ltoa(exp, pchBuffer);

    return pch;
}

#define MAX_DIGITS     15	// ¸ÄÎª 12Î», old--15
static char * ftoa(double dValue, char * chBuffer)  // ×î´ó 17 Î», ·Ç¿ÆÑ§¼ÆÊý·¨ 
{
	int i;
    char * pch = chBuffer;
    if(!pch) return 0;			// chBuffer Ö¸ÕëÊÇ 0 Ôò·µ»Ø 
    if(!IS_DOUBLE_ZERO(dValue))
    {
		unsigned char ucLen;
        double dRound = 5;
        if(dValue < 0)
        {
            *pch++ = '-';
            dValue = -dValue;
        }
        else
        {
            *pch++ = '+';
        }
        ucLen = ltoa((long)dValue, pch); // ¼ÆËã ÕûÊý ²¿·Ö max 15
        //ucLen = strlen(pch);  // ltoa ºóµÄ³¤¶È 
        pch += ucLen;
        *pch++ = '.';
        dValue -= (long long)dValue;	// È¡Ð¡Êý ²¿·Ö 
        ucLen = MAX_DIGITS - ucLen;  // MAX_DIGITS ÕûÊýÎ»+ Ð¡ÊýÎ»
        for(i = 0; i < MAX_DIGITS; i++) dRound *= 0.1; // ×îÐ¡ 4 Éá 5 ÈëÖµ 
        
        for(i = 0; i < ucLen; i++)  // ×ª»»Ð¡Êý²¿·Ö, ´ËÊ± ucLen ÊÇÐ¡ÊýÎ»Êý 
        {
            dValue = (dValue + dRound) * 10; // ´Ó¸ßÎ»±äÆð, ÕûÊý´Î 10 ´Î ·½ 
            pch += ltoa(dValue, pch);
            //pch += strlen(pch);
            dValue -= (int)dValue;  // ¼õ int ÊÇ¶ÔµÄ 
        }
    }
    else
    {
        *pch++ = '0';
        *pch = '\0';
    }
    pch--;
    //while ('0' == *pch) *pch-- = '\0';
    return chBuffer;
}

static void __ecvround(char *numbuf, char *last_digit, const char *after_last, int *decpt)
{
    /* Do we have at all to round the last digit?  */
    if (*after_last > '4') // Èë 
    {
        char *p = last_digit; // Ä¿±ê µØÖ· Î» 
        int carry = 1;

        /* Propagate the rounding through trailing '9' digits.  */
        do
        {
            int sum = *p + carry;
            carry = sum > '9';
            *p-- = sum - carry * 10;
        } while (carry && p >= numbuf);

        /* We have 9999999... which needs to be rounded to 100000..  */
        if (carry && p == numbuf)
        {
            *p = '1';
            *decpt += 1;
        }
    }
}

//char *ecvtbuf(double arg, int ndigits, int *decpt, int *sign, char *buf);
//char *fcvtbuf(double arg, int ndigits, int *decpt, int *sign, char *buf);
static char * ecvtbuf (double value, int ndigits, int *decpt, int *sign, char *buf)  // ×î´ó 20 Î», buf ×î´ó 40, ¸¡µã¿ÆÑ§¼ÆËã·¨ 
{
	//int i;
	char *cvtbuf,*s,*d;
    static char INFINITY[] = "Infinity";  // Ð¡Êý 
    char chBuffer[30];	// [MAX_DIGITS+5];  // 
    char decimal = '.'; /* localeconv()->decimal_point[0] */
	//CPU_INT08U os_err; 
    //char *cvtbuf = (char *)malloc(ndigits + 20); /* +3 for sign, dot, null; */
 
 
    if (ndigits > MAX_DIGITS) ndigits = MAX_DIGITS;   // ¸ÄÎª MAX_DIGITS, old=15, ×î´ó 15 Î» 
    memset(chBuffer, 0, sizeof(chBuffer));  // »º´æÇøÈ«Çå 0 
    cvtbuf = chBuffer; /* new char(ndigits + 20 + 1);*/
    /* two extra for rounding */
    /* 15 extra for alignment */
    s = cvtbuf, d = buf;
    
    /* Produce two extra digits, so we could round properly.  */
    //sprintf (cvtbuf, "%-+.*E", ndigits + 2, value);
    /* add by wdg*/
    ftoaE(cvtbuf, ndigits + 2, value);  //Ð¡ÊýÎ»+2Î»,  max17 ¸¡µã¿ÆÑ§¼ÆËã·¨ , ·ÅÔÚ s ÖÐ 

    /* add end*/
    *decpt = 0;
    
    /* The sign.  */
    *sign = ('-' == *s++) ? 1 : 0;  // Ìø¹ý·ûºÅÎ» 
    /* Special values get special treatment.  */
    if (strncmp(s, "Inf", 3) == 0)
    {
        /* SunOS docs says we have return "Infinity" for NDIGITS >= 8.  */
        memcpy (buf, INFINITY, ndigits >= 8 ? 9 : 3);
        if (ndigits < 8) buf[3] = '\0';
    }
    else if (strcmp(s, "NaN") == 0)
    {
        memcpy(buf, s, 4);
    }
    else  //  È¥µôÐ¡Êý µã , Ö¸Êý Éèµ½  decpt ±äÁ¿ÖÐ 
    {
        char *last_digit, *digit_after_last;
        
        /* Copy (the single) digit before the decimal. È¡Ð¡ÊýµãÇ°µÄ ×Ö·û   */
        while (*s && *s != decimal && d - buf < ndigits)  // ftoaE ÖÐÏÞÖ¹ÊÇ 17 Î», decimal ÊÇÐ¡Êýµã 
           *d++ = *s++;
 
        /* If we don't see any exponent, here's our decimal point.  */
        *decpt = d - buf;
        if(*s) s++;	// Ìø¹ýÐ¡Êýµã 
        
        /* Copy the fraction digits.  */
        while (*s && *s != 'E' && d - buf < ndigits)
            *d++ = *s++;
        
        /* Remember the last digit copied and the one after it.  */
        last_digit = d > buf ? (d - 1) : d;  // ±£´æ Ä¿±ê µØÖ·Î»ÖÃ 
        digit_after_last = s;	// Ô´ µØÖ·Î»ÖÃ (½ô½Ó µÄ×îºóÒ»Î»Öµ )
        
        /* Get past the E in exponent field.  */
        while (*s && *s++ != 'E');  // ÕÒµ½ ²¢Ìø¹ý E Î»
        
        /* Adjust the decimal point by the exponent value.  */
        *decpt += atoi (s);  // ×ª»»ÎªÊý×Ö 
        
        /* Pad with zeroes if needed.  */
        while (d - buf < ndigits) *d++ = '0';
        
        /* Zero-terminate.  */
        *d = '\0';  // ¼ÓÈë Î² ÖÕÖ¹ ·û 
        /* Round if necessary.  */
        __ecvround (buf, last_digit, digit_after_last, decpt);  // ²»ÔÙÔö¼ÓÎ»Êý 
    }

    return buf;
}
// ¸¡µã ×ª»» Ìî³ä º¯Êý ,  ndigits Ð¡ÊýµãºóµÄÎ»Êý , *decpt ÊÇ ÕûÊýÎ», 
static char * fcvtbuf (double value, int ndigits, int *decpt, int *sign, char *buf)  // ¸¡µãÊý×ª»» 
{
    static char INFINITY[] = "Infinity";
    char decimal = '.' /* localeconv()->decimal_point[0] */;
    //int digits = ndigits >= 0 ? ndigits : 0;
    //char *cvtbuf = (char *)malloc(2*DBL_MAX_10_EXP + 16);
    char chBuffer[30];	// [MAX_DIGITS+5];
    char *cvtbuf;
    char *s ;
    char *dot;
    char *pchRet = 0;
	//CPU_INT08U os_err;

    //sprintf (cvtbuf, "%-+#.*f", DBL_MAX_10_EXP + digits + 1, value);
    //ftoa(cvtbuf, DBL_MAX_10_EXP + digits + 1, value);
	cvtbuf = chBuffer;
	s = cvtbuf;
	//--------- added by wuyj 2017.6.2 --------
	if(fabs(value) > 0x7FFFFFFF ) // ³¬·¶Î§
	{	s[0] = '+'; // ÎÞ·ûºÅ 
		 memcpy (s+1,INFINITY,3);	s[4] = '\0';	// ÎÞÇî´ó 
	}
	else
    	ftoa(value, cvtbuf); // ×î´ó 10 Î»  ·Ç¿ÆÑ§¼ÆÊý·¨ 
    
    *sign = ('-' == *s++) ? 1 : 0; /* The sign.  */
    /* Where's the decimal point?  */
    dot = strchr(s, decimal);  // ÕÒÐ¡ÊýµãÎ»ÖÃ 
    
    *decpt = dot ? (dot - s) : strlen(s);  // ¼ÆËãÕûÊý Î»,  Ð´Èë decpt
    
    /* SunOS docs says if NDIGITS is 8 or more, produce "Infinity"   instead of "Inf".  */
    if (strncmp (s, "Inf", 3) == 0)  // Ô´ÖÐ ÊÇ "Inf" ´®,ÎÞÇî´ó,  buf ÊÇ×Ö·û ´æÖü Çø 
    {
        memcpy (buf, INFINITY, ndigits >= 8 ? 9 : 3);
        if (ndigits < 8) buf[3] = '\0';
        pchRet = buf; /*return buf;*/
    }
    //else if (ndigits < 0)  // ÎÞ¾«¶È Ö¸¶¨ < 0 (-1), ±íÊ¾ ÎÞÖ¸¶¨¾«¶È 
    //{/*return ecvtbuf (value, *decpt + ndigits, decpt, sign, buf);*/
    //    pchRet = ecvtbuf (value, *decpt + ndigits, decpt, sign, buf); // max20
    // }
    // else if (*s == '0' && !IS_DOUBLE_ZERO(value)/*value != 0.0*/)  // Ö»ÓÐ Ð¡Êý 
    //{/*return ecvtbuf (value, ndigits, decpt, sign, buf);*/
    //    pchRet = ecvtbuf(value, ndigits, decpt, sign, buf);		// max20
    //}
    else	//max17
    {
        memcpy (buf, s, *decpt);  // ¿½±´ s ÖÐ ÕûÊý²¿·Ö ×Ö·û´® 
        if (s[*decpt] == decimal) // ÈôÓÐ Ð¡Êý 
        {
            memcpy (buf + *decpt, s + *decpt + 1, ndigits); //È¡Ð¡Êý²¿·Ö, Ð¡Êýµã²» Òª 
            buf[*decpt + ndigits] = '\0';
        }
        else
        {
            buf[*decpt] = '\0';
        }
        __ecvround (buf, buf + *decpt + ndigits - 1,
            s + *decpt + ndigits + 1, decpt);
        pchRet = buf; /*return buf;*/
    }
    /*delete [] cvtbuf; */
    return pchRet;
}
#define SPRTBUFFSIZE MAX_DIGITS+10 // 25, 40 // ÒÔÇ° Îª 80 
static int cfltcvt(double value, char *buffer, char fmt, int precision) /* ·µ»Ø ×Ö·ûÊý  Convert floating point number to text */
{
	int pos;
    int decpt, sign;
    char cvtbuf[30];	//[SPRTBUFFSIZE];
    int capexp = 0;
	char *bufx = buffer;	// ³õµØÖ· 




	//--------- added by wuyj 2017.6.2 --------
	if((fabs(value) > 0x1FFFFFFF ) && ('f' == fmt))
	{
		fmt = 'E';	// ³¬·¶Î§ ²ÉÓÃ ¿ÆÑ§ ¼ÆÊý·¨ 
	}
	if( fabs(value)<0.000001f) 
		value = 0.0;
	//------------------------------------------
    if ('G' == fmt || 'E' == fmt)  // ×Ô¶¯ »ò ¿ÆÑ§¼ÆÊý 
    {
        capexp = 1;
        fmt += 'a' - 'A';  // »¯Îª Ð¡Ð´ 
    }

    if (fmt == 'g')  // ¸ù¾ÝÊý¾Ý´óÐ¡×Ô¶¯Ñ¡Ôñ 10½øÖÆ»ò ¿ÆÑ§¼ÆÊý·¨ 
    {
        char * digits = ecvtbuf(value, precision, &decpt, &sign, cvtbuf); // max20
        int magnitude = decpt - 1;
        if (magnitude < -4  ||  magnitude > precision - 1)
        {
            fmt = 'e';
            precision -= 1;
        }
        else
        {
            fmt = 'f';
            precision -= decpt;
        }
    }

    if ('e' == fmt)  // ¿ÆÑ§¼ÆÊý·¨ 
    {
        char * digits = ecvtbuf(value, precision + 1, &decpt, &sign, cvtbuf);  //max20
        int exp = 0;
        if (sign) *buffer++ = '-';
        *buffer++ = *digits;
        if (precision > 0) *buffer++ = '.';
        memcpy(buffer, digits + 1, precision);
        buffer += precision;
        *buffer++ = capexp ? 'E' : 'e';

        if (decpt == 0)
        {
            exp = (IS_DOUBLE_ZERO(value)) ? 0 : -1; /*       if (value == 0.0)*/
        }
        else
        {
            exp = decpt - 1;
        }
        
        if (exp < 0)
        {
            *buffer++ = '-';
            exp = -exp;
        }
        else
        {
            *buffer++ = '+';
        }
        
        //buffer[2] = (exp % 10) + '0';  ²»ÐèÒª °ÙÎ»Êý 
        //exp /= 10;
        buffer[1] = (exp % 10) + '0';
        exp /= 10;
        buffer[0] = (exp % 10) + '0';
        buffer += 2;
    }
    else if ('f' == fmt)  // µ¥¾« 10Ê±ÖÆ·¨ 
    {
        char * digits = fcvtbuf(value, precision, &decpt, &sign, cvtbuf);  // max20 
        if (sign) *buffer++ = '-';
        if (*digits)  // ¿½±´ ×Ö·û´® 
        {
            if (decpt <= 0) // < 0 
            {
                *buffer++ = '0';
                *buffer++ = '.';
                for ( pos = 0; pos < -decpt; pos++) // Ð¡Êýµãºó ¼ÓÈë decpt ¸ö 0
                {
                    *buffer++ = '0';
                }
                while(*digits) *buffer++ = *digits++; // ¿½±´ Î²Êý 
            }
            else
            {
                int pos = 0;
                while(*digits)  // Ö±½Ó¿½±´ Êý¾Ý ´® 
                {
                    if (pos++ == decpt) *buffer++ = '.'; // ¼ÓÈëÐ¡Êýµã 
                    *buffer++ = *digits++;
                }
            }
        }
        else  // ÎÞ´® , ÒÔ '0' ²¹³ä 
        {
            *buffer++ = '0';
            if(precision > 0)
            {
                *buffer++ = '.';
                for(pos = 0; pos < precision; pos++)
                {
                    *buffer++ = '0';
                }
            }
        }
    }

    *buffer = '\0';

	return buffer - bufx;
}

static void forcdecpt(char *buffer)
{
    while (*buffer)
    {
        if (*buffer == '.') return;
        if (*buffer == 'e' || *buffer == 'E') break;
        buffer++;
    }

    if(*buffer)
    {
        int n = strlen(buffer);
        while(n > 0) 
        {
            buffer[n + 1] = buffer[n];
            n--;
        }

        *buffer = '.';
    }
    else
    {
        *buffer++ = '.';
        *buffer = '\0';
    }
}

static void cropzeros(char *buffer)
{
    char *stop;
    while (*buffer && *buffer != '.') buffer++;

    if (*buffer++)
    {
        while (*buffer && *buffer != 'e' && *buffer != 'E') buffer++;
        stop = buffer--;
        while('0' == *buffer) buffer--;
        if('.' == *buffer) buffer--;
        while(*++buffer = *stop++);
    }
}

static char * flt(char *str, double num, int size, int precision, char fmt, int flags) // ¸¡µãÊý×ª»» 
{
    char tmp[SPRTBUFFSIZE];  // 40 ÒÔÇ°Îª 80 
    char c, sign;
    int n, i;


    /* Left align means no zero padding */
    if (flags & LEFT) flags &= ~ZEROPAD;

    /* Determine padding and sign char */
    c = (flags & ZEROPAD) ? '0' : ' ';
    sign = 0;
    if (flags & SIGN)
    {
        if (num < 0.0)
        {
            sign = '-';
            num = -num;
            size--;
        }
        else if (flags & PLUS)
        {
            sign = '+';
            size--;
        }
        else if (flags & SPACE)
        {
            sign = ' ';
            size--;
        }
    }

    /* Compute the precision value */
    if (precision < 0)
    {
        precision = 6; /* Default precision: 6 */
    }
    else if (precision == 0 && fmt == 'g')
    {
        precision = 1; /* ANSI specified */
    }
    /* Convert floating point number to text */
    n = cfltcvt(num, tmp, fmt, precision);  /* ×î´ó 20 Î» Convert floating point number to text */

    /* '#' and precision == 0 means force a decimal point */
    if ((flags & SPECIAL) && precision == 0) forcdecpt(tmp);

    /* 'g' format means crop zero unless '#' given */
    if (fmt == 'g' && !(flags & SPECIAL)) cropzeros(tmp);

    n = strlen(tmp);

    /* Output number with alignment and padding */
    size -= n;
    if(!(flags & (ZEROPAD | LEFT)))
    {
        while(size-- > 0) *str++ = ' ';
    }
    if(sign) *str++ = sign;
    
    if(!(flags & LEFT))
    {
        while(size-- > 0) *str++ = c;
    }
    for(i = 0; i < n; i++)
    {
        *str++ = tmp[i];
    }
    
    while(size-- > 0) *str++ = ' ';

    return str;
}

#endif  // ifndef float
#include <BOOL.h>
#define MAXFORMATCHARNO	120
#define CHARBUFSIZE		MAXFORMATCHARNO+30			// Ò»´ÎËùÐèµÄ bufsize ÊÇ 150 ×Ö·û 
static int vsprintf(char *buf, const char *fmt, va_list args) /*×î³¤ 120×Ö·û, Ðè·ÖÅä  º¯Êý·µ»ØÒÑ¾­´¦ÀíµÄ×Ö·û´®³¤¶È*/ 
{
	//int i;
    char *str;
    int field_width;      /* Width of output field */

    for (str = buf; *fmt; fmt++)  // Õ¹¿ª , µ± *fmt == 0 Ê± Ñ­»· ÖÕÖ¹ 
    {
        unsigned long num;
        int base = 10;
        int flags = 0; 			/* Flags to number()    Process flags */
        int qualifier = -1;     /* 'h', 'l', or 'L' for integer fields */
        int precision = -1;     /* Min. # of digits for integers; max number of chars for from string */
        bool bFmt = true;

		if((str-buf)>=MAXFORMATCHARNO)	break;				// ³¬¹ý MAXFORMATCHARNO Ôò ÍË³ö 
        if (*fmt != '%')		// ·Ç '%' Ôò Ö»×ªÒÆ str µ½ buf ÖÐ 
        {
            *str++ = *fmt;
            continue;
        }
        //------ Óöµ½ '%' Ê± ----------
        bFmt = true;   /* ¸ñÊ½ ±êÖ¾ ÖÃ 1 */ 
        while(bFmt)
        {
            fmt++; /* This also skips first '%' */
            switch (*fmt)	/* 5 ÖÖ ¸ñÊ½ */ 
            {
                case '-': flags |= LEFT; break;  // ×ó¶ÔÆë 16 = 0x10
                case '+': flags |= PLUS; break;	 // Õý¶ÔÆë 		0x04
                case ' ': flags |= SPACE; break;	// ¿Õ¸ñ¶ÔÆë 0x08
                case '#': flags |= SPECIAL; break;	// ÌØÊâ 	0x20
                case '0': flags |= ZEROPAD; break;	// 0 ¶ÔÆë 	0x01   SIGN=0x02 LARGE=0x40 Î´ÓÃ 
                default:  bFmt = false;
            }
        }
        
        /* Get field width , È¡¸ñÊ½ ¿í¶ÈÖµ */
        field_width = -1;
        if (is_digit(*fmt))  // Ò»´® Êý×Ö ±íÊ¾¿í¶È 
        {
            field_width = skip_atoi(&fmt); /* È¡¿í¶ÈÖµ, ²¢ÒÆ¶¯ fmt */
        }
        else if ('*' == *fmt)  /* Í¨Åä·û, ²ÉÓÃ È¡ int ÐÍ ±äÁ¿Öµ  */
        {
            fmt++;
            field_width = va_arg(args, int); /* È¡³ö args ËùÖ¸ ±äÁ¿ Öµ, ²¢ÒÆ¶¯ args Ö¸Ïò ÏÂÒ»Î»ÖÃ */
            if (field_width < 0)		// Ð¡ÓÚ 0 ´Ó ×ó ¶ÔÆë 
            {
                field_width = -field_width;   // ÉèÎª ×ó 
                flags |= LEFT;
            }
        }
		//-------added by wuyj, ×î´ó 25 Î» ---------
		if(field_width > 25)	field_width = 25;

        /* Get the precision , È¡¾«¶È */
        precision = -1;
        if ('.' == *fmt)	/* ÓÐÐ¡Êýµã */
        {
            ++fmt;
            if (is_digit(*fmt))	/* ÊÇÊý×Ö ÔòÈ¡ Ð¡ÊýµãÎ»Êý */ 
            {
                precision = skip_atoi(&fmt);	// È¡Î»Êý 
            }
            else if ('*' == *fmt) /* Í¨Åä·û, ²ÉÓÃ È¡ int ÐÍ ±äÁ¿Öµ  */
            {
                ++fmt;
                precision = va_arg(args, int); /* È¡ int ÐÍ ±äÁ¿Öµ  */ 
            }
            if (precision < 0) precision = 0;	/* Ð¡ÓÚ 0 Ôò µÈÓÚ 0 */ 
        }

        /* Get the conversion qualifier, È¡×ª»»Ô¤¶¨Òå, 3 ¸ö ¼´ h,l,L 3 ÖÖ */
        qualifier = -1;
        if ('h' == *fmt || 'l' == *fmt || 'L' == *fmt)  // Ô¤Ñ¡ ¸ñÊ½ --- qualifier, ×ª»»¸ñÊ½ 
        {
            qualifier = *fmt;
            fmt++;
        }

        /* Default base, È¡×ª»»ÀàÐÍ  */
        base = 10;
        switch (*fmt)
        {
            case 'c':  /* µ¥×Ö·û */ 
            {
                if (!(flags & LEFT)) while (--field_width > 0) *str++ = ' ';  // ·Ç×ó¶ÔÆë , ÒÔ ' ' Ìî³ä 
                *str++ = (unsigned char) va_arg(args, int); /* È¡±äÁ¿Öµ */ 
                while (--field_width > 0) *str++ = ' '; /* ¿íÈ²»¹»Ôò ÒÔ ' ' Ìî³ä */
                continue;
            }
            case 's': /* ×Ö·û ´® */ 
            {
                int len;
                char * s = va_arg(args, char *);  // È¡Ê×Ö¸Õë 
                if (!s) s = "<NULL>";	// ¿ÕÖ¸Õë , ÔòÒÔ <NULL> Ìæ»» 
                len = strnlen(s, precision);	// È¡¾«¶ÈÖµ ÔÊÐí ³¤¶È , ¼ÆËã×Ö·û´®³¤¶È \
				if(len > 130) len = 130; // ÏÞÖ¹ ³¤¶È 
                if (!(flags & LEFT)) while (len < field_width--) *str++ = ' ';
                memcpy(str,s,len); str += len;  //for ( i = 0; i < len; ++i) *str++ = *s++;
                while (len < field_width--) *str++ = ' ';
                continue;
            }
            case 'p':	/* ÒÔÖ¸ÕëµÄ ÐÎÊ½ÏÔÊ¾ , ½«Ö¸ÕëÏÔÊ¾Îª 16 ½øÖÆ (32bit) */ 
            {
                if (-1 == field_width)  // ÎÞ¿í¶È¿ØÖÆ 
                {
                    field_width = 2 * sizeof(void *); // 2 ¸ö 16 Î»Öµ 
                    flags |= ZEROPAD;				  /* ¸ñÊ½ÒÔÌî³ä 0 */ 
                }
				/*                 char * number(char *str, long num, int base, int size, int precision, int type)*/
                str = number(str, (unsigned long) va_arg(args, void *), 16, field_width, precision, flags);
                continue;	// Ìø¹ý 
            }
            case 'n': // ±íÊ¾Ìø¹ý, ²»ÏÔÊ¾  ´¢´æsPrintf  ÖÐÇ°ÃæµÄ×Ö·û¸öÊý
            {
                if ('l' == qualifier)
                {
                    long *ip = va_arg(args, long *);
                    *ip = (str - buf);   // ×Ö·û¸öÊý 
                }
                else
                {
                    int *ip = va_arg(args, int *);
                    *ip = (str - buf); // ×Ö·û¸öÊý 
                }
                continue;	// Ìø¹ý 
            }
			/*  ÔÝÊ±²»Ö§³Ö 
            case 'A':  // ´óÐ´ ×Ö·û ¸¡µãÊý¡¢Ê®Áù½øÖÆÊý×ÖºÍp-¼ÇÊý·¨£¨£Ã£¹£¹£©
            {
                flags |= LARGE; // no break 
            }
            case 'a': // Ð¡ Ð´  ¸¡µãÊý¡¢Ê®Áù½øÖÆÊý×ÖºÍp-¼ÇÊý·¨£¨£Ã£¹£¹£©

            {
                if ('l' == qualifier)	// ³¤ÐÍ ,×î³¤6 ¸ö8Î»
                {
                    str = eaddr(str, va_arg(args, unsigned char *), field_width, precision, flags); // 6 ¸ö8Î»( *addr) µÄÖµ×ª»»Îª ASICII ±íÊ¾
                }
                else	
                {
                    str = iaddr(str, va_arg(args, unsigned char *), field_width, precision, flags);
                }
                continue;  // Ìø¹ý 
            }
			*/
                /* Integer number formats - set up the flags and "break" */
            case 'o':	// 8 ½øÖÆ 
            {
                base = 8;
                break;
            }
            case 'X':	// ´óÐ´ 16 ½øÖÆ 
            {
                flags |= LARGE; /* no break */
            }
            case 'x':
            {
                base = 16;	// Ð¡Ð´ 16 ½øÖÆ 
                break;
            }
            case 'd':	// Ê® ½øÖÆ 
            case 'i':	// ÕûÐÍ 
            {
                flags |= SIGN; /* no break */
            }
            case 'u':	// ÎÞ·ûºÅÐÍ 
            {
                break;
            }
#ifndef NOFLOAT
            case 'E':
            case 'G':
            case 'e':
            case 'f':
            case 'g':
            {
                str = flt(str, va_arg(args, double), field_width, precision, *fmt, flags | SIGN); /* ¸¡µãÊý×ª»» */
                continue;
            }
#endif
            default:
            {
                if (*fmt != '%') *str++ = '%';
                if (*fmt)
                {
                    *str++ = *fmt;
                }
                else // ²»Õ¼¿Õ¼ä 
                {
                    --fmt;
                }
                continue;  // Ìø¹ýÒÔÏÂ 
            }
        }  /* end of switch (*fmt) */
		/* È¡Êý num , ²¢ ÒÆ¶¯ ²Î Êý µØ Ö·  */ 
        if (qualifier == 'l')	// ³¤ ÐÍ
        {
            num = va_arg(args, unsigned long);
        }
        else if (qualifier == 'h') //  int ÐÍ, 16bits
        {
            if (flags & SIGN)
                num = va_arg(args, short);
            else
                num = va_arg(args, unsigned short);
        }
        else if (flags & SIGN)		// ´ø·ûºÅ 
        {
            num = va_arg(args, int);
        }
        else						// ÆäËü ,x,X °´ long ÐÍ È¡Êý 
        {
            num = va_arg(args, unsigned long);
        }
        
        str = number(str, num, base, field_width, precision, flags);
    } /* end of for (str = buf; *fmt; fmt++) */

    *str = '\0';
    return str - buf;	// ·µ»Ø ×Ö·û´®³¤¶È 
}

int sprintf(char *buf, const char *fmt, ...)  // µ÷ÓÃ Ðè¶ÑÕ» 100,  Ò»´Î×î¶à¸ñÊ½»¯ 120 ×Ö·û 
{
    va_list args;
    int n;

    va_start(args, fmt);  // args Ö¸Ïò fmt µÄÎ²²¿, ³õÊ¼»¯²ÎÊýÖ¸Õë
    n = vsprintf(buf, fmt, args);  // º¯Êý·Å»ØÒÑ¾­´¦ÀíµÄ×Ö·û´®³¤¶È 
    va_end(args);		//arge Ö¸Ïò 0 Î», Óëva_start Åä¶Ô³öÏÖ£¬´¦Àí args Ö¸Õë

    return n;
}

void ssprintf(const char *fmt, ...) // ×Ö·û´®ÏÔÊ¾, ×î¶à 150bytes
{
    va_list args;
    int n;
	char pStr1[150];
	char *pStr = pStr1;

	//----------------------
	pStr++ ;	// Ìø¹ý³¤¶È 	
	*pStr++ = 150;	//  ÕýÈ·

    va_start(args, fmt);  // args Ö¸Ïò fmt µÄÎ²²¿, ³õÊ¼»¯²ÎÊýÖ¸Õë
    n = vsprintf(pStr+2, fmt, args);  // º¯Êý·Å»ØÒÑ¾­´¦ÀíµÄ×Ö·û´®³¤¶È 
    va_end(args);		//arge Ö¸Ïò 0 Î», Óëva_start Åä¶Ô³öÏÖ£¬´¦Àí args Ö¸Õë

	//------ ÏÔÊ¾ -----------
	pStr[0] = n;
	WritePortSCIB(pStr+2,n); // Èô»º´æ ×ã¹», Ôò ¹ØÖÐ¶Ï Ò»´ÎÐÔ ÌîÈë. ÏÔÊ¾ 

}




//----------------The End-------------------------
