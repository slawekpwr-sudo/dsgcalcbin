.class Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;
.super Ljava/lang/Object;
.source "ChangeLogParser.java"


# static fields
.field private static final CVS1129_INPUT_DATE:Ljava/text/SimpleDateFormat;

.field private static final GET_COMMENT:I = 0x3

.field private static final GET_DATE:I = 0x2

.field private static final GET_FILE:I = 0x1

.field private static final GET_PREVIOUS_REV:I = 0x5

.field private static final GET_REVISION:I = 0x4

.field private static final INPUT_DATE:Ljava/text/SimpleDateFormat;


# instance fields
.field private author:Ljava/lang/String;

.field private comment:Ljava/lang/String;

.field private date:Ljava/lang/String;

.field private final entries:Ljava/util/Hashtable;

.field private file:Ljava/lang/String;

.field private previousRevision:Ljava/lang/String;

.field private revision:Ljava/lang/String;

.field private status:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 43
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "yyyy/MM/dd HH:mm:ss"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->INPUT_DATE:Ljava/text/SimpleDateFormat;

    .line 48
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "yyyy-MM-dd HH:mm:ss Z"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->CVS1129_INPUT_DATE:Ljava/text/SimpleDateFormat;

    const-string v0, "UTC"

    .line 52
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    .line 53
    sget-object v1, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->INPUT_DATE:Ljava/text/SimpleDateFormat;

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 54
    sget-object v1, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->CVS1129_INPUT_DATE:Ljava/text/SimpleDateFormat;

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 65
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->status:I

    .line 68
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->entries:Ljava/util/Hashtable;

    return-void
.end method

.method private parseDate(Ljava/lang/String;)Ljava/util/Date;
    .locals 3

    .line 245
    :try_start_0
    sget-object v0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->INPUT_DATE:Ljava/text/SimpleDateFormat;

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 248
    :catch_0
    :try_start_1
    sget-object v0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->CVS1129_INPUT_DATE:Ljava/text/SimpleDateFormat;

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    .line 250
    :catch_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Invalid date format: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private processComment(Ljava/lang/String;)V
    .locals 3

    const-string v0, "line.separator"

    .line 125
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "============================================================================="

    .line 126
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 130
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p1, v0

    .line 132
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    invoke-virtual {v0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    .line 133
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->saveEntry()V

    const/4 p1, 0x1

    .line 134
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->status:I

    goto :goto_0

    :cond_0
    const-string v1, "----------------------------"

    .line 135
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 136
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p1, v0

    .line 138
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    invoke-virtual {v0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    const/4 p1, 0x5

    .line 139
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->status:I

    goto :goto_0

    .line 141
    :cond_1
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method private processDate(Ljava/lang/String;)V
    .locals 3

    const-string v0, "date:"

    .line 183
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x3b

    .line 187
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x6

    .line 188
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->date:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    const-string v2, "author: "

    .line 190
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    .line 191
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    const/16 v2, 0x8

    add-int/2addr v2, v1

    .line 192
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->author:Ljava/lang/String;

    const/4 p1, 0x3

    .line 194
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->status:I

    const-string p1, ""

    .line 198
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private processFile(Ljava/lang/String;)V
    .locals 2

    const-string v0, "Working file:"

    .line 151
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    .line 153
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->file:Ljava/lang/String;

    const/4 p1, 0x4

    .line 155
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->status:I

    :cond_0
    return-void
.end method

.method private processGetPreviousRevision(Ljava/lang/String;)V
    .locals 3

    const-string v0, "revision "

    .line 208
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    .line 212
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->previousRevision:Ljava/lang/String;

    .line 214
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->saveEntry()V

    .line 216
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->previousRevision:Ljava/lang/String;

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->revision:Ljava/lang/String;

    const/4 p1, 0x2

    .line 217
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->status:I

    return-void

    .line 209
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Unexpected line from CVS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private processRevision(Ljava/lang/String;)V
    .locals 1

    const-string v0, "revision"

    .line 165
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    .line 167
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->revision:Ljava/lang/String;

    const/4 p1, 0x2

    .line 169
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->status:I

    goto :goto_0

    :cond_0
    const-string v0, "======"

    .line 170
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 173
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->status:I

    :cond_1
    :goto_0
    return-void
.end method

.method private saveEntry()V
    .locals 5

    .line 224
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->date:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->author:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 226
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->entries:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 227
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->date:Ljava/lang/String;

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->parseDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    .line 228
    new-instance v2, Lorg/apache/tools/ant/taskdefs/cvslib/CVSEntry;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->author:Ljava/lang/String;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    invoke-direct {v2, v1, v3, v4}, Lorg/apache/tools/ant/taskdefs/cvslib/CVSEntry;-><init>(Ljava/util/Date;Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->entries:Ljava/util/Hashtable;

    invoke-virtual {v1, v0, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 231
    :cond_0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->entries:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lorg/apache/tools/ant/taskdefs/cvslib/CVSEntry;

    .line 234
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->file:Ljava/lang/String;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->revision:Ljava/lang/String;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->previousRevision:Ljava/lang/String;

    invoke-virtual {v2, v0, v1, v3}, Lorg/apache/tools/ant/taskdefs/cvslib/CVSEntry;->addFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getEntrySetAsArray()[Lorg/apache/tools/ant/taskdefs/cvslib/CVSEntry;
    .locals 5

    .line 76
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->entries:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->size()I

    move-result v0

    new-array v0, v0, [Lorg/apache/tools/ant/taskdefs/cvslib/CVSEntry;

    .line 78
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->entries:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v3, v2, 0x1

    .line 79
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/taskdefs/cvslib/CVSEntry;

    aput-object v4, v0, v2

    move v2, v3

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 259
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->file:Ljava/lang/String;

    .line 260
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->date:Ljava/lang/String;

    .line 261
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->author:Ljava/lang/String;

    .line 262
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->comment:Ljava/lang/String;

    .line 263
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->revision:Ljava/lang/String;

    .line 264
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->previousRevision:Ljava/lang/String;

    return-void
.end method

.method public stdout(Ljava/lang/String;)V
    .locals 2

    .line 90
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->status:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 110
    :cond_0
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->processGetPreviousRevision(Ljava/lang/String;)V

    goto :goto_0

    .line 98
    :cond_1
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->processRevision(Ljava/lang/String;)V

    goto :goto_0

    .line 106
    :cond_2
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->processComment(Ljava/lang/String;)V

    goto :goto_0

    .line 102
    :cond_3
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->processDate(Ljava/lang/String;)V

    goto :goto_0

    .line 94
    :cond_4
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->reset()V

    .line 95
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/cvslib/ChangeLogParser;->processFile(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
