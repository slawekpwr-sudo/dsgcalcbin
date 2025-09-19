.class Lio/rong/imkit/manager/SendImageManager$UploadController;
.super Ljava/lang/Object;
.source "SendImageManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/manager/SendImageManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UploadController"
.end annotation


# instance fields
.field executingMessage:Lio/rong/imlib/model/Message;

.field final pendingMessages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lio/rong/imkit/manager/SendImageManager;


# direct methods
.method public constructor <init>(Lio/rong/imkit/manager/SendImageManager;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->this$0:Lio/rong/imkit/manager/SendImageManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    return-void
.end method

.method static synthetic access$300(Lio/rong/imkit/manager/SendImageManager$UploadController;)V
    .locals 0

    .line 115
    invoke-direct {p0}, Lio/rong/imkit/manager/SendImageManager$UploadController;->polling()V

    return-void
.end method

.method private polling()V
    .locals 4

    .line 181
    iget-object v0, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    const-string v1, "SendImageManager"

    .line 182
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "polling "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 184
    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/Message;

    iput-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    .line 185
    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->this$0:Lio/rong/imkit/manager/SendImageManager;

    invoke-static {v1}, Lio/rong/imkit/manager/SendImageManager;->access$200(Lio/rong/imkit/manager/SendImageManager;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_0

    .line 187
    :cond_0
    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const/4 v1, 0x0

    .line 188
    iput-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    .line 190
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public cancel(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 5

    .line 150
    iget-object v0, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    monitor-enter v0

    .line 151
    :try_start_0
    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 153
    iget-object v3, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imlib/model/Message;

    .line 154
    invoke-virtual {v3}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    invoke-virtual {v4, p1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 155
    iget-object v4, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 158
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x0

    .line 159
    iput-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    .line 160
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public cancel(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V
    .locals 5

    .line 164
    iget-object v0, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    monitor-enter v0

    .line 165
    :try_start_0
    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 167
    iget-object v3, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imlib/model/Message;

    .line 168
    invoke-virtual {v3}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    invoke-virtual {v4, p1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 169
    invoke-virtual {v3}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 170
    invoke-virtual {v3}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v4

    if-ne v4, p3, :cond_0

    .line 171
    iget-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 175
    :cond_1
    :goto_1
    iget-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x0

    .line 176
    iput-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    .line 177
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public execute(Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 124
    iget-object v0, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    monitor-enter v0

    .line 125
    :try_start_0
    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    iget-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    if-nez p1, :cond_0

    .line 127
    iget-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/Message;

    iput-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    .line 128
    iget-object p1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->this$0:Lio/rong/imkit/manager/SendImageManager;

    invoke-static {p1}, Lio/rong/imkit/manager/SendImageManager;->access$200(Lio/rong/imkit/manager/SendImageManager;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 130
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public reset()V
    .locals 4

    const-string v0, "SendImageManager"

    const-string v1, "Rest Sending Images."

    .line 134
    invoke-static {v0, v1}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object v0, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    monitor-enter v0

    .line 136
    :try_start_0
    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/model/Message;

    .line 137
    sget-object v3, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v2, v3}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 138
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v3

    invoke-virtual {v3}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v3

    invoke-virtual {v3, v2}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_0

    .line 140
    :cond_0
    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->pendingMessages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 141
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    iget-object v0, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    if-eqz v0, :cond_1

    .line 143
    sget-object v1, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 144
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, v1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 145
    iput-object v0, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    :cond_1
    return-void

    :catchall_0
    move-exception v1

    .line 141
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public run()V
    .locals 6

    .line 195
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/manager/SendImageManager$UploadController;->executingMessage:Lio/rong/imlib/model/Message;

    new-instance v5, Lio/rong/imkit/manager/SendImageManager$UploadController$1;

    invoke-direct {v5, p0}, Lio/rong/imkit/manager/SendImageManager$UploadController$1;-><init>(Lio/rong/imkit/manager/SendImageManager$UploadController;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Lio/rong/imkit/RongIM;->sendImageMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;ZLio/rong/imlib/RongIMClient$SendImageMessageCallback;)V

    return-void
.end method
