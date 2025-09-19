.class public final Lorg/apache/tools/ant/util/DateUtils;
.super Ljava/lang/Object;
.source "DateUtils.java"


# static fields
.field public static final DATE_HEADER_FORMAT:Ljava/text/DateFormat;

.field public static final ISO8601_DATETIME_PATTERN:Ljava/lang/String; = "yyyy-MM-dd\'T\'HH:mm:ss"

.field public static final ISO8601_DATE_PATTERN:Ljava/lang/String; = "yyyy-MM-dd"

.field public static final ISO8601_TIME_PATTERN:Ljava/lang/String; = "HH:mm:ss"

.field private static final LIMITS:[D

.field private static final MINUTES_FORMAT:Ljava/text/ChoiceFormat;

.field private static final MINUTES_PART:[Ljava/lang/String;

.field private static final MINUTE_SECONDS:Ljava/text/MessageFormat;

.field private static final ONE_HOUR:I = 0x3c

.field private static final ONE_MINUTE:I = 0x3c

.field private static final ONE_SECOND:I = 0x3e8

.field private static final SECONDS_FORMAT:Ljava/text/ChoiceFormat;

.field private static final SECONDS_PART:[Ljava/lang/String;

.field private static final TEN:I = 0xa


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 66
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "EEE, dd MMM yyyy HH:mm:ss "

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lorg/apache/tools/ant/util/DateUtils;->DATE_HEADER_FORMAT:Ljava/text/DateFormat;

    .line 71
    new-instance v0, Ljava/text/MessageFormat;

    const-string v1, "{0}{1}"

    invoke-direct {v0, v1}, Ljava/text/MessageFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/util/DateUtils;->MINUTE_SECONDS:Ljava/text/MessageFormat;

    const/4 v0, 0x3

    new-array v0, v0, [D

    .line 74
    fill-array-data v0, :array_0

    sput-object v0, Lorg/apache/tools/ant/util/DateUtils;->LIMITS:[D

    const-string v0, ""

    const-string v1, "1 minute "

    const-string v2, "{0,number} minutes "

    .line 76
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/util/DateUtils;->MINUTES_PART:[Ljava/lang/String;

    const-string v0, "0 seconds"

    const-string v1, "1 second"

    const-string v2, "{1,number} seconds"

    .line 78
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/util/DateUtils;->SECONDS_PART:[Ljava/lang/String;

    .line 80
    new-instance v0, Ljava/text/ChoiceFormat;

    sget-object v1, Lorg/apache/tools/ant/util/DateUtils;->LIMITS:[D

    sget-object v2, Lorg/apache/tools/ant/util/DateUtils;->MINUTES_PART:[Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/text/ChoiceFormat;-><init>([D[Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/util/DateUtils;->MINUTES_FORMAT:Ljava/text/ChoiceFormat;

    .line 83
    new-instance v0, Ljava/text/ChoiceFormat;

    sget-object v1, Lorg/apache/tools/ant/util/DateUtils;->LIMITS:[D

    sget-object v2, Lorg/apache/tools/ant/util/DateUtils;->SECONDS_PART:[Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/text/ChoiceFormat;-><init>([D[Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/util/DateUtils;->SECONDS_FORMAT:Ljava/text/ChoiceFormat;

    .line 87
    sget-object v0, Lorg/apache/tools/ant/util/DateUtils;->MINUTE_SECONDS:Ljava/text/MessageFormat;

    sget-object v1, Lorg/apache/tools/ant/util/DateUtils;->MINUTES_FORMAT:Ljava/text/ChoiceFormat;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/text/MessageFormat;->setFormat(ILjava/text/Format;)V

    .line 88
    sget-object v0, Lorg/apache/tools/ant/util/DateUtils;->MINUTE_SECONDS:Ljava/text/MessageFormat;

    sget-object v1, Lorg/apache/tools/ant/util/DateUtils;->SECONDS_FORMAT:Ljava/text/ChoiceFormat;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Ljava/text/MessageFormat;->setFormat(ILjava/text/Format;)V

    return-void

    nop

    :array_0
    .array-data 8
        0x0
        0x3ff0000000000000L    # 1.0
        0x4000000000000000L    # 2.0
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createDateFormat(Ljava/lang/String;)Ljava/text/DateFormat;
    .locals 1

    .line 144
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-string p0, "GMT"

    .line 145
    invoke-static {p0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p0

    .line 146
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    const/4 p0, 0x1

    .line 147
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    return-object v0
.end method

.method public static format(JLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 103
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-static {v0, p2}, Lorg/apache/tools/ant/util/DateUtils;->format(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static format(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 114
    invoke-static {p1}, Lorg/apache/tools/ant/util/DateUtils;->createDateFormat(Ljava/lang/String;)Ljava/text/DateFormat;

    move-result-object p1

    .line 115
    invoke-virtual {p1, p0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatElapsedTime(J)Ljava/lang/String;
    .locals 6

    const-wide/16 v0, 0x3e8

    .line 132
    div-long/2addr p0, v0

    const-wide/16 v0, 0x3c

    .line 133
    div-long v2, p0, v0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 134
    new-instance v5, Ljava/lang/Long;

    invoke-direct {v5, v2, v3}, Ljava/lang/Long;-><init>(J)V

    const/4 v2, 0x0

    aput-object v5, v4, v2

    new-instance v2, Ljava/lang/Long;

    rem-long/2addr p0, v0

    invoke-direct {v2, p0, p1}, Ljava/lang/Long;-><init>(J)V

    const/4 p0, 0x1

    aput-object v2, v4, p0

    .line 135
    sget-object p0, Lorg/apache/tools/ant/util/DateUtils;->MINUTE_SECONDS:Ljava/text/MessageFormat;

    invoke-virtual {p0, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateForHeader()Ljava/lang/String;
    .locals 8

    .line 204
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 205
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    const/4 v2, 0x0

    .line 206
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v5, 0x5

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/4 v6, 0x7

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/16 v7, 0xe

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual/range {v1 .. v7}, Ljava/util/TimeZone;->getOffset(IIIIII)I

    move-result v1

    .line 212
    new-instance v2, Ljava/lang/StringBuffer;

    if-gez v1, :cond_0

    const-string v3, "-"

    goto :goto_0

    :cond_0
    const-string v3, "+"

    :goto_0
    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 213
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const v3, 0x36ee80

    .line 214
    div-int v3, v1, v3

    const v4, 0xea60

    .line 215
    div-int/2addr v1, v4

    mul-int/lit8 v4, v3, 0x3c

    sub-int/2addr v1, v4

    const-string v4, "0"

    const/16 v5, 0xa

    if-ge v3, v5, :cond_1

    .line 217
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 219
    :cond_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    if-ge v1, v5, :cond_2

    .line 221
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 223
    :cond_2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 224
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v3, Lorg/apache/tools/ant/util/DateUtils;->DATE_HEADER_FORMAT:Ljava/text/DateFormat;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getPhaseOfMoon(Ljava/util/Calendar;)I
    .locals 5

    const/4 v0, 0x6

    .line 187
    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x1

    .line 188
    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result p0

    add-int/lit16 p0, p0, -0x76c

    rem-int/lit8 p0, p0, 0x13

    add-int/2addr p0, v2

    mul-int/lit8 v2, p0, 0xb

    add-int/lit8 v2, v2, 0x12

    .line 189
    rem-int/lit8 v2, v2, 0x1e

    const/16 v3, 0xb

    const/16 v4, 0x19

    if-ne v2, v4, :cond_0

    if-gt p0, v3, :cond_1

    :cond_0
    const/16 p0, 0x18

    if-ne v2, p0, :cond_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    :cond_2
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x6

    add-int/2addr v1, v3

    .line 193
    rem-int/lit16 v1, v1, 0xb1

    div-int/lit8 v1, v1, 0x16

    and-int/lit8 p0, v1, 0x7

    return p0
.end method

.method public static parseIso8601Date(Ljava/lang/String;)Ljava/util/Date;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 255
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static parseIso8601DateTime(Ljava/lang/String;)Ljava/util/Date;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 240
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static parseIso8601DateTimeOrDate(Ljava/lang/String;)Ljava/util/Date;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 272
    :try_start_0
    invoke-static {p0}, Lorg/apache/tools/ant/util/DateUtils;->parseIso8601DateTime(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 274
    :catch_0
    invoke-static {p0}, Lorg/apache/tools/ant/util/DateUtils;->parseIso8601Date(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method
