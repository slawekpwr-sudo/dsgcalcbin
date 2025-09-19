.class public Lorg/apache/tools/ant/taskdefs/EchoXML;
.super Lorg/apache/tools/ant/util/XMLFragment;
.source "EchoXML.java"


# static fields
.field private static final ERROR_NO_XML:Ljava/lang/String; = "No nested XML specified"


# instance fields
.field private append:Z

.field private file:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Lorg/apache/tools/ant/util/XMLFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 5

    .line 71
    new-instance v0, Lorg/apache/tools/ant/util/DOMElementWriter;

    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->append:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/util/DOMElementWriter;-><init>(Z)V

    const/4 v1, 0x0

    .line 74
    :try_start_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->file:Ljava/io/File;

    if-eqz v2, :cond_0

    .line 75
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->append:Z

    invoke-direct {v2, v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    goto :goto_0

    .line 77
    :cond_0
    new-instance v2, Lorg/apache/tools/ant/taskdefs/LogOutputStream;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;-><init>(Lorg/apache/tools/ant/ProjectComponent;I)V

    :goto_0
    move-object v1, v2

    .line 79
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/EchoXML;->getFragment()Lorg/w3c/dom/DocumentFragment;

    move-result-object v2

    invoke-interface {v2}, Lorg/w3c/dom/DocumentFragment;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 83
    check-cast v2, Lorg/w3c/dom/Element;

    invoke-virtual {v0, v2, v1}, Lorg/apache/tools/ant/util/DOMElementWriter;->write(Lorg/w3c/dom/Element;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    return-void

    .line 81
    :cond_1
    :try_start_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v2, "No nested XML specified"

    invoke-direct {v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 87
    :try_start_2
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :catch_1
    move-exception v0

    .line 85
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 91
    :goto_1
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 89
    throw v0
.end method

.method public setAppend(Z)V
    .locals 0

    .line 64
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->append:Z

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->file:Ljava/io/File;

    return-void
.end method
