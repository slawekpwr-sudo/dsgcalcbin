.class public Lorg/apache/tools/ant/taskdefs/Tstamp;
.super Lorg/apache/tools/ant/Task;
.source "Tstamp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Tstamp$Unit;,
        Lorg/apache/tools/ant/taskdefs/Tstamp$CustomFormat;
    }
.end annotation


# instance fields
.field private customFormats:Ljava/util/Vector;

.field private prefix:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 47
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Tstamp;->customFormats:Ljava/util/Vector;

    const-string v0, ""

    .line 48
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Tstamp;->prefix:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/Tstamp;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Tstamp;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private setProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 108
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Tstamp;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Tstamp;->prefix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public createFormat()Lorg/apache/tools/ant/taskdefs/Tstamp$CustomFormat;
    .locals 2

    .line 98
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Tstamp$CustomFormat;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Tstamp$CustomFormat;-><init>(Lorg/apache/tools/ant/taskdefs/Tstamp;)V

    .line 99
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Tstamp;->customFormats:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-object v0
.end method

.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 70
    :try_start_0
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 72
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Tstamp;->customFormats:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .line 73
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 74
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/taskdefs/Tstamp$CustomFormat;

    .line 75
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Tstamp;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Tstamp;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v4

    invoke-virtual {v2, v3, v0, v4}, Lorg/apache/tools/ant/taskdefs/Tstamp$CustomFormat;->execute(Lorg/apache/tools/ant/Project;Ljava/util/Date;Lorg/apache/tools/ant/Location;)V

    goto :goto_0

    .line 78
    :cond_0
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMdd"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-string v2, "DSTAMP"

    .line 79
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v1}, Lorg/apache/tools/ant/taskdefs/Tstamp;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HHmm"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-string v2, "TSTAMP"

    .line 82
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v1}, Lorg/apache/tools/ant/taskdefs/Tstamp;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "MMMM d yyyy"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v2, "TODAY"

    .line 86
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Lorg/apache/tools/ant/taskdefs/Tstamp;->setProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 89
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setPrefix(Ljava/lang/String;)V
    .locals 2

    .line 57
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Tstamp;->prefix:Ljava/lang/String;

    .line 58
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Tstamp;->prefix:Ljava/lang/String;

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 59
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Tstamp;->prefix:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Tstamp;->prefix:Ljava/lang/String;

    :cond_0
    return-void
.end method
