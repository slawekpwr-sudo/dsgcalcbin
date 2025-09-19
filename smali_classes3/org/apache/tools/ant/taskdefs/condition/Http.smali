.class public Lorg/apache/tools/ant/taskdefs/condition/Http;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "Http.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/condition/Condition;


# static fields
.field private static final ERROR_BEGINS:I = 0x190


# instance fields
.field private errorsBeginAt:I

.field private spec:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->spec:Ljava/lang/String;

    const/16 v0, 0x190

    .line 47
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->errorsBeginAt:I

    return-void
.end method


# virtual methods
.method public eval()Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->spec:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 66
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Checking for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->spec:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/condition/Http;->log(Ljava/lang/String;I)V

    .line 68
    :try_start_0
    new-instance v0, Ljava/net/URL;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->spec:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v2, 0x0

    .line 70
    :try_start_1
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    .line 71
    instance-of v3, v0, Ljava/net/HttpURLConnection;

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 72
    check-cast v0, Ljava/net/HttpURLConnection;

    .line 73
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 74
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "Result code for "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->spec:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v5, " was "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v1}, Lorg/apache/tools/ant/taskdefs/condition/Http;->log(Ljava/lang/String;I)V

    if-lez v0, :cond_0

    .line 76
    iget v1, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->errorsBeginAt:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_1

    if-ge v0, v1, :cond_0

    return v4

    :cond_0
    return v2

    :cond_1
    return v4

    :catch_0
    return v2

    :catch_1
    move-exception v0

    .line 85
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Badly formed URL: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->spec:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 64
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No url specified in http condition"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setErrorsBeginAt(I)V
    .locals 0

    .line 55
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->errorsBeginAt:I

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/condition/Http;->spec:Ljava/lang/String;

    return-void
.end method
