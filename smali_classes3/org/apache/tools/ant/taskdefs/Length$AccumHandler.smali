.class Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;
.super Lorg/apache/tools/ant/taskdefs/Length$Handler;
.source "Length.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Length;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AccumHandler"
.end annotation


# instance fields
.field private accum:J

.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Length;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Length;)V
    .locals 2

    const/4 v0, 0x0

    .line 302
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Length$Handler;-><init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V

    .line 301
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->this$0:Lorg/apache/tools/ant/taskdefs/Length;

    const-wide/16 v0, 0x0

    .line 299
    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J

    return-void
.end method

.method protected constructor <init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V
    .locals 0

    .line 305
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Length$Handler;-><init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V

    .line 304
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->this$0:Lorg/apache/tools/ant/taskdefs/Length;

    const-wide/16 p1, 0x0

    .line 299
    iput-wide p1, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J

    return-void
.end method


# virtual methods
.method protected getAccum()J
    .locals 2

    .line 308
    iget-wide v0, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J

    return-wide v0
.end method

.method protected declared-synchronized handle(Lorg/apache/tools/ant/types/Resource;)V
    .locals 5

    monitor-enter p0

    .line 311
    :try_start_0
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getSize()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 313
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->this$0:Lorg/apache/tools/ant/taskdefs/Length;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Size unknown for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lorg/apache/tools/ant/taskdefs/Length;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 315
    :cond_0
    iget-wide v2, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J

    add-long/2addr v2, v0

    iput-wide v2, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 317
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
