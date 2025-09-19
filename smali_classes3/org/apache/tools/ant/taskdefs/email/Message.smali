.class public Lorg/apache/tools/ant/taskdefs/email/Message;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "Message.java"


# instance fields
.field private buffer:Ljava/lang/StringBuffer;

.field private charset:Ljava/lang/String;

.field private messageSource:Ljava/io/File;

.field private mimeType:Ljava/lang/String;

.field private specified:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->messageSource:Ljava/io/File;

    .line 37
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->buffer:Ljava/lang/StringBuffer;

    const-string v1, "text/plain"

    .line 38
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->mimeType:Ljava/lang/String;

    const/4 v1, 0x0

    .line 39
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->specified:Z

    .line 40
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->charset:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 62
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->messageSource:Ljava/io/File;

    .line 37
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->buffer:Ljava/lang/StringBuffer;

    const-string v1, "text/plain"

    .line 38
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->mimeType:Ljava/lang/String;

    const/4 v1, 0x0

    .line 39
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->specified:Z

    .line 40
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->charset:Ljava/lang/String;

    .line 63
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->messageSource:Ljava/io/File;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 52
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->messageSource:Ljava/io/File;

    .line 37
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->buffer:Ljava/lang/StringBuffer;

    const-string v1, "text/plain"

    .line 38
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->mimeType:Ljava/lang/String;

    const/4 v1, 0x0

    .line 39
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->specified:Z

    .line 40
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->charset:Ljava/lang/String;

    .line 53
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/email/Message;->addText(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public getCharset()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->charset:Ljava/lang/String;

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public isMimeTypeSpecified()Z
    .locals 1

    .line 147
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->specified:Z

    return v0
.end method

.method public print(Ljava/io/PrintStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->charset:Ljava/lang/String;

    new-instance v1, Ljava/io/PrintWriter;

    if-eqz v0, :cond_0

    new-instance v2, Ljava/io/OutputStreamWriter;

    invoke-direct {v2, p1, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    goto :goto_0

    :cond_0
    invoke-direct {v1, p1}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    .line 121
    :goto_0
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->messageSource:Ljava/io/File;

    if-eqz p1, :cond_2

    .line 123
    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 126
    :try_start_0
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 128
    :goto_1
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 129
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/email/Message;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    invoke-virtual {v3, v2}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 132
    :cond_1
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    goto :goto_2

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    throw p1

    .line 135
    :cond_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/email/Message;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->buffer:Ljava/lang/StringBuffer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 137
    :goto_2
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method public setCharset(Ljava/lang/String;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->charset:Ljava/lang/String;

    return-void
.end method

.method public setMimeType(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->mimeType:Ljava/lang/String;

    const/4 p1, 0x1

    .line 94
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->specified:Z

    return-void
.end method

.method public setSrc(Ljava/io/File;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/email/Message;->messageSource:Ljava/io/File;

    return-void
.end method
