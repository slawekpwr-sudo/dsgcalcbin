.class public Lorg/apache/tools/ant/types/selectors/DateSelector;
.super Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;
.source "DateSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/selectors/DateSelector$TimeComparisons;
    }
.end annotation


# static fields
.field public static final CHECKDIRS_KEY:Ljava/lang/String; = "checkdirs"

.field public static final DATETIME_KEY:Ljava/lang/String; = "datetime"

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field public static final GRANULARITY_KEY:Ljava/lang/String; = "granularity"

.field public static final MILLIS_KEY:Ljava/lang/String; = "millis"

.field public static final PATTERN_KEY:Ljava/lang/String; = "pattern"

.field public static final WHEN_KEY:Ljava/lang/String; = "when"


# instance fields
.field private dateTime:Ljava/lang/String;

.field private granularity:J

.field private includeDirs:Z

.field private millis:J

.field private pattern:Ljava/lang/String;

.field private when:Lorg/apache/tools/ant/types/TimeComparison;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/selectors/DateSelector;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 66
    invoke-direct {p0}, Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;-><init>()V

    const-wide/16 v0, -0x1

    .line 42
    iput-wide v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->millis:J

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->dateTime:Ljava/lang/String;

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->includeDirs:Z

    const-wide/16 v0, 0x0

    .line 45
    iput-wide v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->granularity:J

    .line 47
    sget-object v0, Lorg/apache/tools/ant/types/TimeComparison;->EQUAL:Lorg/apache/tools/ant/types/TimeComparison;

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->when:Lorg/apache/tools/ant/types/TimeComparison;

    .line 67
    sget-object v0, Lorg/apache/tools/ant/types/selectors/DateSelector;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v0}, Lorg/apache/tools/ant/util/FileUtils;->getFileTimestampGranularity()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->granularity:J

    return-void
.end method


# virtual methods
.method public getMillis()J
    .locals 2

    .line 101
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->dateTime:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/DateSelector;->validate()V

    .line 104
    :cond_0
    iget-wide v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->millis:J

    return-wide v0
.end method

.method public isSelected(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)Z
    .locals 7

    .line 245
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/DateSelector;->validate()V

    .line 247
    invoke-virtual {p3}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->includeDirs:Z

    if-eqz p1, :cond_1

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->when:Lorg/apache/tools/ant/types/TimeComparison;

    invoke-virtual {p3}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    iget-wide v3, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->millis:J

    iget-wide v5, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->granularity:J

    invoke-virtual/range {v0 .. v6}, Lorg/apache/tools/ant/types/TimeComparison;->evaluate(JJJ)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public setCheckdirs(Z)V
    .locals 0

    .line 124
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->includeDirs:Z

    return-void
.end method

.method public setDatetime(Ljava/lang/String;)V
    .locals 2

    .line 114
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->dateTime:Ljava/lang/String;

    const-wide/16 v0, -0x1

    .line 115
    iput-wide v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->millis:J

    return-void
.end method

.method public setGranularity(I)V
    .locals 2

    int-to-long v0, p1

    .line 133
    iput-wide v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->granularity:J

    return-void
.end method

.method public setMillis(J)V
    .locals 0

    .line 93
    iput-wide p1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->millis:J

    return-void
.end method

.method public setParameters([Lorg/apache/tools/ant/types/Parameter;)V
    .locals 4

    .line 170
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;->setParameters([Lorg/apache/tools/ant/types/Parameter;)V

    if-eqz p1, :cond_6

    const/4 v0, 0x0

    .line 172
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_6

    .line 173
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "millis"

    .line 174
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 176
    :try_start_0
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setMillis(J)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    .line 178
    :catch_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Invalid millisecond setting "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    aget-object v2, p1, v0

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setError(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_0
    const-string v2, "datetime"

    .line 181
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 182
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setDatetime(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_1
    const-string v2, "checkdirs"

    .line 183
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 184
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setCheckdirs(Z)V

    goto :goto_1

    :cond_2
    const-string v2, "granularity"

    .line 185
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 187
    :try_start_1
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setGranularity(I)V
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 189
    :catch_1
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Invalid granularity setting "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    aget-object v2, p1, v0

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setError(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v2, "when"

    .line 192
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 193
    new-instance v1, Lorg/apache/tools/ant/types/TimeComparison;

    aget-object v2, p1, v0

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/apache/tools/ant/types/TimeComparison;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setWhen(Lorg/apache/tools/ant/types/TimeComparison;)V

    goto :goto_1

    :cond_4
    const-string v2, "pattern"

    .line 194
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 195
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setPattern(Ljava/lang/String;)V

    goto :goto_1

    .line 197
    :cond_5
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Invalid parameter "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setError(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method public setPattern(Ljava/lang/String;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->pattern:Ljava/lang/String;

    return-void
.end method

.method public setWhen(Lorg/apache/tools/ant/types/TimeComparison;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->when:Lorg/apache/tools/ant/types/TimeComparison;

    return-void
.end method

.method public setWhen(Lorg/apache/tools/ant/types/selectors/DateSelector$TimeComparisons;)V
    .locals 0

    .line 143
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setWhen(Lorg/apache/tools/ant/types/TimeComparison;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 74
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "{dateselector date: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 75
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->dateTime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " compare: "

    .line 76
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->when:Lorg/apache/tools/ant/types/TimeComparison;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/TimeComparison;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " granularity: "

    .line 77
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 78
    iget-wide v1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->granularity:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    .line 79
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->pattern:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v1, " pattern: "

    .line 80
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->pattern:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_0
    const-string v1, "}"

    .line 82
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 83
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public verifySettings()V
    .locals 6

    const-string v0, "Date of "

    .line 208
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->dateTime:Ljava/lang/String;

    const-wide/16 v2, 0x0

    if-nez v1, :cond_0

    iget-wide v4, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->millis:J

    cmp-long v1, v4, v2

    if-gez v1, :cond_0

    const-string v0, "You must provide a datetime or the number of milliseconds."

    .line 209
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setError(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 211
    :cond_0
    iget-wide v4, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->millis:J

    cmp-long v1, v4, v2

    if-gez v1, :cond_3

    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->dateTime:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 213
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->pattern:Ljava/lang/String;

    if-nez v1, :cond_1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v4, 0x3

    invoke-static {v4, v4, v1}, Ljava/text/DateFormat;->getDateTimeInstance(IILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v1

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/text/SimpleDateFormat;

    invoke-direct {v4, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    move-object v1, v4

    .line 219
    :goto_0
    :try_start_0
    iget-object v4, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->dateTime:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-virtual {p0, v4, v5}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setMillis(J)V

    .line 220
    iget-wide v4, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->millis:J

    cmp-long v1, v4, v2

    if-gez v1, :cond_3

    .line 221
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->dateTime:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " results in negative milliseconds value"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " relative to epoch (January 1, 1970, 00:00:00 GMT)."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setError(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 226
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->dateTime:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, " Cannot be parsed correctly. It should be in"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/DateSelector;->pattern:Ljava/lang/String;

    if-nez v0, :cond_2

    const-string v0, " MM/DD/YYYY HH:MM AM_PM"

    :cond_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, " format."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/DateSelector;->setError(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method
