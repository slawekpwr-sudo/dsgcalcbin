.class public Lcom/umeng/message/MessageNotificationQueue;
.super Ljava/lang/Object;
.source "MessageNotificationQueue.java"


# static fields
.field private static volatile b:Lcom/umeng/message/MessageNotificationQueue;


# instance fields
.field private final a:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/umeng/message/entity/UNotificationItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/MessageNotificationQueue;->a:Ljava/util/LinkedList;

    return-void
.end method

.method public static getInstance()Lcom/umeng/message/MessageNotificationQueue;
    .locals 2

    .line 19
    sget-object v0, Lcom/umeng/message/MessageNotificationQueue;->b:Lcom/umeng/message/MessageNotificationQueue;

    if-nez v0, :cond_1

    .line 20
    const-class v0, Lcom/umeng/message/MessageNotificationQueue;

    monitor-enter v0

    .line 21
    :try_start_0
    sget-object v1, Lcom/umeng/message/MessageNotificationQueue;->b:Lcom/umeng/message/MessageNotificationQueue;

    if-nez v1, :cond_0

    .line 22
    new-instance v1, Lcom/umeng/message/MessageNotificationQueue;

    invoke-direct {v1}, Lcom/umeng/message/MessageNotificationQueue;-><init>()V

    sput-object v1, Lcom/umeng/message/MessageNotificationQueue;->b:Lcom/umeng/message/MessageNotificationQueue;

    .line 24
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 26
    :cond_1
    :goto_0
    sget-object v0, Lcom/umeng/message/MessageNotificationQueue;->b:Lcom/umeng/message/MessageNotificationQueue;

    return-object v0
.end method


# virtual methods
.method public addLast(Lcom/umeng/message/entity/UNotificationItem;)V
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/umeng/message/MessageNotificationQueue;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    return-void
.end method

.method public getQueue()Ljava/util/LinkedList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedList<",
            "Lcom/umeng/message/entity/UNotificationItem;",
            ">;"
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/umeng/message/MessageNotificationQueue;->a:Ljava/util/LinkedList;

    return-object v0
.end method

.method public pollFirst()Lcom/umeng/message/entity/UNotificationItem;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/umeng/message/MessageNotificationQueue;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/umeng/message/entity/UNotificationItem;

    return-object v0
.end method

.method public remove(Lcom/umeng/message/entity/UNotificationItem;)V
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/umeng/message/MessageNotificationQueue;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public size()I
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/umeng/message/MessageNotificationQueue;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    return v0
.end method
