.class public Lorg/apache/tools/ant/XmlLogger;
.super Ljava/lang/Object;
.source "XmlLogger.java"

# interfaces
.implements Lorg/apache/tools/ant/BuildLogger;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/XmlLogger$TimedElement;
    }
.end annotation


# static fields
.field private static final BUILD_TAG:Ljava/lang/String; = "build"

.field private static final ERROR_ATTR:Ljava/lang/String; = "error"

.field private static final LOCATION_ATTR:Ljava/lang/String; = "location"

.field private static final MESSAGE_TAG:Ljava/lang/String; = "message"

.field private static final NAME_ATTR:Ljava/lang/String; = "name"

.field private static final PRIORITY_ATTR:Ljava/lang/String; = "priority"

.field private static final STACKTRACE_TAG:Ljava/lang/String; = "stacktrace"

.field private static final TARGET_TAG:Ljava/lang/String; = "target"

.field private static final TASK_TAG:Ljava/lang/String; = "task"

.field private static final TIME_ATTR:Ljava/lang/String; = "time"

.field private static builder:Ljavax/xml/parsers/DocumentBuilder;


# instance fields
.field private buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

.field private doc:Lorg/w3c/dom/Document;

.field private msgOutputLevel:I

.field private outStream:Ljava/io/PrintStream;

.field private targets:Ljava/util/Hashtable;

.field private tasks:Ljava/util/Hashtable;

.field private threadStacks:Ljava/util/Hashtable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    invoke-static {}, Lorg/apache/tools/ant/XmlLogger;->getDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/XmlLogger;->builder:Ljavax/xml/parsers/DocumentBuilder;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 54
    iput v0, p0, Lorg/apache/tools/ant/XmlLogger;->msgOutputLevel:I

    .line 96
    sget-object v0, Lorg/apache/tools/ant/XmlLogger;->builder:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilder;->newDocument()Lorg/w3c/dom/Document;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    .line 98
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->tasks:Ljava/util/Hashtable;

    .line 100
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->targets:Ljava/util/Hashtable;

    .line 105
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->threadStacks:Ljava/util/Hashtable;

    const/4 v0, 0x0

    .line 109
    iput-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    return-void
.end method

.method private static getDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;
    .locals 2

    .line 68
    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 70
    new-instance v1, Ljava/lang/ExceptionInInitializerError;

    invoke-direct {v1, v0}, Ljava/lang/ExceptionInInitializerError;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private getStack()Ljava/util/Stack;
    .locals 3

    .line 211
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->threadStacks:Ljava/util/Hashtable;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Stack;

    if-nez v0, :cond_0

    .line 213
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    .line 214
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->threadStacks:Ljava/util/Hashtable;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method private getTaskElement(Lorg/apache/tools/ant/Task;)Lorg/apache/tools/ant/XmlLogger$TimedElement;
    .locals 3

    .line 352
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->tasks:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    if-eqz v0, :cond_0

    return-object v0

    .line 357
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->tasks:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 358
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/Task;

    .line 359
    instance-of v2, v1, Lorg/apache/tools/ant/UnknownElement;

    if-eqz v2, :cond_1

    .line 360
    move-object v2, v1

    check-cast v2, Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {v2}, Lorg/apache/tools/ant/UnknownElement;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object v2

    if-ne v2, p1, :cond_1

    .line 361
    iget-object p1, p0, Lorg/apache/tools/ant/XmlLogger;->tasks:Ljava/util/Hashtable;

    invoke-virtual {p1, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public buildFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 5

    .line 151
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {v2}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$100(Lorg/apache/tools/ant/XmlLogger$TimedElement;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 152
    iget-object v2, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {v2}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v2

    invoke-static {v0, v1}, Lorg/apache/tools/ant/DefaultLogger;->formatTime(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "time"

    invoke-interface {v2, v1, v0}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getException()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 156
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getException()Ljava/lang/Throwable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "error"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getException()Ljava/lang/Throwable;

    move-result-object v0

    .line 161
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    invoke-static {v0}, Lorg/apache/tools/ant/util/StringUtils;->getStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/w3c/dom/Document;->createCDATASection(Ljava/lang/String;)Lorg/w3c/dom/CDATASection;

    move-result-object v0

    .line 162
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    const-string v2, "stacktrace"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    .line 163
    invoke-interface {v1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 164
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 167
    :cond_0
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    const-string v1, "XmlLogger.file"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "log.xml"

    .line 171
    :cond_1
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    const-string v1, "ant.XmlLogger.stylesheet.uri"

    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    const-string p1, "log.xsl"

    :cond_2
    const/4 v1, 0x0

    .line 180
    :try_start_0
    iget-object v2, p0, Lorg/apache/tools/ant/XmlLogger;->outStream:Ljava/io/PrintStream;

    if-nez v2, :cond_3

    .line 182
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 184
    :cond_3
    new-instance v0, Ljava/io/OutputStreamWriter;

    const-string v3, "UTF8"

    invoke-direct {v0, v2, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v2, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"

    .line 185
    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    .line 187
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "<?xml-stylesheet type=\"text/xsl\" href=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "\"?>\n\n"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 190
    :cond_4
    new-instance p1, Lorg/apache/tools/ant/util/DOMElementWriter;

    invoke-direct {p1}, Lorg/apache/tools/ant/util/DOMElementWriter;-><init>()V

    iget-object v2, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {v2}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "\t"

    invoke-virtual {p1, v2, v0, v3, v4}, Lorg/apache/tools/ant/util/DOMElementWriter;->write(Lorg/w3c/dom/Element;Ljava/io/Writer;ILjava/lang/String;)V

    .line 191
    invoke-virtual {v0}, Ljava/io/Writer;->flush()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 197
    :try_start_2
    invoke-virtual {v0}, Ljava/io/Writer;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 203
    :catch_0
    iput-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v1, v0

    goto :goto_0

    :catchall_1
    move-exception p1

    move-object v0, v1

    goto :goto_1

    :catch_2
    move-exception p1

    .line 193
    :goto_0
    :try_start_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v2, "Unable to write log file"

    invoke-direct {v0, v2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1
    if-eqz v0, :cond_5

    .line 197
    :try_start_4
    invoke-virtual {v0}, Ljava/io/Writer;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 200
    :catch_3
    :cond_5
    throw p1
.end method

.method public buildStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 2

    .line 138
    new-instance p1, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;-><init>(Lorg/apache/tools/ant/XmlLogger$1;)V

    iput-object p1, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    .line 139
    iget-object p1, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$102(Lorg/apache/tools/ant/XmlLogger$TimedElement;J)J

    .line 140
    iget-object p1, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    const-string v1, "build"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$202(Lorg/apache/tools/ant/XmlLogger$TimedElement;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;

    return-void
.end method

.method public messageLogged(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 4

    .line 378
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getPriority()I

    move-result v0

    .line 379
    iget v1, p0, Lorg/apache/tools/ant/XmlLogger;->msgOutputLevel:I

    if-le v0, v1, :cond_0

    return-void

    .line 382
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    const-string v1, "message"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 385
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getPriority()I

    move-result v1

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const-string v1, "debug"

    goto :goto_0

    :cond_1
    const-string v1, "info"

    goto :goto_0

    :cond_2
    const-string v1, "warn"

    goto :goto_0

    :cond_3
    const-string v1, "error"

    :goto_0
    const-string v2, "priority"

    .line 399
    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getException()Ljava/lang/Throwable;

    move-result-object v1

    const/4 v2, 0x4

    .line 402
    iget v3, p0, Lorg/apache/tools/ant/XmlLogger;->msgOutputLevel:I

    if-gt v2, v3, :cond_4

    if-eqz v1, :cond_4

    .line 403
    iget-object v2, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    invoke-static {v1}, Lorg/apache/tools/ant/util/StringUtils;->getStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/w3c/dom/Document;->createCDATASection(Ljava/lang/String;)Lorg/w3c/dom/CDATASection;

    move-result-object v1

    .line 404
    iget-object v2, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    const-string v3, "stacktrace"

    invoke-interface {v2, v3}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v2

    .line 405
    invoke-interface {v2, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 406
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v1, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 408
    :cond_4
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createCDATASection(Ljava/lang/String;)Lorg/w3c/dom/CDATASection;

    move-result-object v1

    .line 409
    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    const/4 v1, 0x0

    .line 413
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object v2

    .line 415
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTarget()Lorg/apache/tools/ant/Target;

    move-result-object p1

    if-eqz v2, :cond_5

    .line 417
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/XmlLogger;->getTaskElement(Lorg/apache/tools/ant/Task;)Lorg/apache/tools/ant/XmlLogger$TimedElement;

    move-result-object v1

    :cond_5
    if-nez v1, :cond_6

    if-eqz p1, :cond_6

    .line 420
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->targets:Ljava/util/Hashtable;

    invoke-virtual {v1, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    :cond_6
    if-eqz v1, :cond_7

    .line 436
    invoke-static {v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_1

    .line 438
    :cond_7
    iget-object p1, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {p1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :goto_1
    return-void
.end method

.method public setEmacsMode(Z)V
    .locals 0

    return-void
.end method

.method public setErrorPrintStream(Ljava/io/PrintStream;)V
    .locals 0

    return-void
.end method

.method public setMessageOutputLevel(I)V
    .locals 0

    .line 452
    iput p1, p0, Lorg/apache/tools/ant/XmlLogger;->msgOutputLevel:I

    return-void
.end method

.method public setOutputPrintStream(Ljava/io/PrintStream;)V
    .locals 2

    .line 462
    new-instance v0, Ljava/io/PrintStream;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;Z)V

    iput-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->outStream:Ljava/io/PrintStream;

    return-void
.end method

.method public targetFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 5

    .line 249
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTarget()Lorg/apache/tools/ant/Target;

    move-result-object p1

    .line 250
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->targets:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    if-eqz v0, :cond_3

    .line 252
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$100(Lorg/apache/tools/ant/XmlLogger$TimedElement;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 254
    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-static {v1, v2}, Lorg/apache/tools/ant/DefaultLogger;->formatTime(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "time"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 258
    invoke-direct {p0}, Lorg/apache/tools/ant/XmlLogger;->getStack()Ljava/util/Stack;

    move-result-object v2

    .line 259
    invoke-virtual {v2}, Ljava/util/Stack;->empty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 260
    invoke-virtual {v2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    if-ne v3, v0, :cond_0

    .line 267
    invoke-virtual {v2}, Ljava/util/Stack;->empty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 268
    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    goto :goto_0

    .line 262
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Mismatch - popped element = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v2, " finished target element = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-nez v1, :cond_2

    .line 272
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_1

    .line 274
    :cond_2
    invoke-static {v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 277
    :cond_3
    :goto_1
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->targets:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public targetStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 4

    .line 232
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTarget()Lorg/apache/tools/ant/Target;

    move-result-object p1

    .line 233
    new-instance v0, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;-><init>(Lorg/apache/tools/ant/XmlLogger$1;)V

    .line 234
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$102(Lorg/apache/tools/ant/XmlLogger$TimedElement;J)J

    .line 235
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    const-string v2, "target"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$202(Lorg/apache/tools/ant/XmlLogger$TimedElement;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;

    .line 236
    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/Target;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "name"

    invoke-interface {v1, v3, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->targets:Ljava/util/Hashtable;

    invoke-virtual {v1, p1, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    invoke-direct {p0}, Lorg/apache/tools/ant/XmlLogger;->getStack()Ljava/util/Stack;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public taskFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 5

    .line 313
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object p1

    .line 314
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->tasks:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    if-eqz v0, :cond_4

    .line 316
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$100(Lorg/apache/tools/ant/XmlLogger$TimedElement;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 317
    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-static {v1, v2}, Lorg/apache/tools/ant/DefaultLogger;->formatTime(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "time"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 322
    iget-object v2, p0, Lorg/apache/tools/ant/XmlLogger;->targets:Ljava/util/Hashtable;

    invoke-virtual {v2, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    :cond_0
    if-nez v2, :cond_1

    .line 325
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->buildElement:Lorg/apache/tools/ant/XmlLogger$TimedElement;

    invoke-static {v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_0

    .line 327
    :cond_1
    invoke-static {v2}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 329
    :goto_0
    invoke-direct {p0}, Lorg/apache/tools/ant/XmlLogger;->getStack()Ljava/util/Stack;

    move-result-object v1

    .line 330
    invoke-virtual {v1}, Ljava/util/Stack;->empty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 331
    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    if-ne v1, v0, :cond_2

    goto :goto_1

    .line 333
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Mismatch - popped element = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, " finished task element = "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 338
    :cond_3
    :goto_1
    iget-object v0, p0, Lorg/apache/tools/ant/XmlLogger;->tasks:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 340
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Unknown task "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, " not in "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lorg/apache/tools/ant/XmlLogger;->tasks:Ljava/util/Hashtable;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public taskStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 5

    .line 289
    new-instance v0, Lorg/apache/tools/ant/XmlLogger$TimedElement;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;-><init>(Lorg/apache/tools/ant/XmlLogger$1;)V

    .line 290
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$102(Lorg/apache/tools/ant/XmlLogger$TimedElement;J)J

    .line 291
    iget-object v1, p0, Lorg/apache/tools/ant/XmlLogger;->doc:Lorg/w3c/dom/Document;

    const-string v2, "task"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$202(Lorg/apache/tools/ant/XmlLogger$TimedElement;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;

    .line 293
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object v1

    .line 294
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/Task;->getTaskName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, ""

    .line 298
    :cond_0
    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v3

    const-string v4, "name"

    invoke-interface {v3, v4, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    invoke-static {v0}, Lorg/apache/tools/ant/XmlLogger$TimedElement;->access$200(Lorg/apache/tools/ant/XmlLogger$TimedElement;)Lorg/w3c/dom/Element;

    move-result-object v2

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/Location;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "location"

    invoke-interface {v2, v3, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    iget-object p1, p0, Lorg/apache/tools/ant/XmlLogger;->tasks:Ljava/util/Hashtable;

    invoke-virtual {p1, v1, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    invoke-direct {p0}, Lorg/apache/tools/ant/XmlLogger;->getStack()Ljava/util/Stack;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
