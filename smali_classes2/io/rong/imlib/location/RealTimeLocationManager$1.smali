.class Lio/rong/imlib/location/RealTimeLocationManager$1;
.super Ljava/lang/Object;
.source "RealTimeLocationManager.java"

# interfaces
.implements Lio/rong/imlib/ModuleManager$MessageRouter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/location/RealTimeLocationManager;->init(Landroid/content/Context;Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;Lio/rong/imlib/IHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/location/RealTimeLocationManager;


# direct methods
.method constructor <init>(Lio/rong/imlib/location/RealTimeLocationManager;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocationManager$1;->this$0:Lio/rong/imlib/location/RealTimeLocationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceived(Lio/rong/imlib/model/Message;IZI)Z
    .locals 4

    .line 62
    iget-object p3, p0, Lio/rong/imlib/location/RealTimeLocationManager$1;->this$0:Lio/rong/imlib/location/RealTimeLocationManager;

    invoke-static {p3}, Lio/rong/imlib/location/RealTimeLocationManager;->access$000(Lio/rong/imlib/location/RealTimeLocationManager;)Ljava/util/List;

    move-result-object p3

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-interface {p3, p4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p3

    .line 63
    iget-object p4, p0, Lio/rong/imlib/location/RealTimeLocationManager$1;->this$0:Lio/rong/imlib/location/RealTimeLocationManager;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v0

    invoke-static {p4, v0, v1}, Lio/rong/imlib/location/RealTimeLocationManager;->access$100(Lio/rong/imlib/location/RealTimeLocationManager;J)J

    move-result-wide v0

    if-eqz p3, :cond_3

    const-wide/16 v2, 0x7530

    cmp-long p4, v0, v2

    if-gez p4, :cond_3

    if-nez p2, :cond_3

    .line 68
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p2

    .line 69
    instance-of p4, p2, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    if-eqz p4, :cond_0

    .line 70
    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocationManager$1;->this$0:Lio/rong/imlib/location/RealTimeLocationManager;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p3

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object p4

    invoke-static {p2, p3, p4}, Lio/rong/imlib/location/RealTimeLocationManager;->access$200(Lio/rong/imlib/location/RealTimeLocationManager;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocation;

    move-result-object p2

    .line 71
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p3

    const/4 p4, 0x3

    .line 72
    iput p4, p3, Landroid/os/Message;->what:I

    .line 73
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSenderUserId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p3, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 74
    invoke-virtual {p2, p3}, Lio/rong/imlib/location/RealTimeLocation;->sendMessage(Landroid/os/Message;)V

    const/4 p1, 0x0

    return p1

    .line 76
    :cond_0
    instance-of p4, p2, Lio/rong/imlib/location/message/RealTimeLocationJoinMessage;

    if-eqz p4, :cond_1

    .line 77
    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocationManager$1;->this$0:Lio/rong/imlib/location/RealTimeLocationManager;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p4

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p4, v0}, Lio/rong/imlib/location/RealTimeLocationManager;->access$200(Lio/rong/imlib/location/RealTimeLocationManager;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocation;

    move-result-object p2

    .line 78
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p4

    const/4 v0, 0x4

    .line 79
    iput v0, p4, Landroid/os/Message;->what:I

    .line 80
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSenderUserId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 81
    invoke-virtual {p2, p4}, Lio/rong/imlib/location/RealTimeLocation;->sendMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 82
    :cond_1
    instance-of p4, p2, Lio/rong/imlib/location/message/RealTimeLocationQuitMessage;

    if-eqz p4, :cond_2

    .line 83
    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocationManager$1;->this$0:Lio/rong/imlib/location/RealTimeLocationManager;

    invoke-static {p2}, Lio/rong/imlib/location/RealTimeLocationManager;->access$300(Lio/rong/imlib/location/RealTimeLocationManager;)Ljava/util/HashMap;

    move-result-object p2

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p2, :cond_3

    .line 84
    iget-object p4, p2, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-eqz p4, :cond_3

    .line 85
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p4

    const/4 v0, 0x5

    .line 86
    iput v0, p4, Landroid/os/Message;->what:I

    .line 87
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSenderUserId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 88
    iget-object p1, p2, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1, p4}, Lio/rong/imlib/location/RealTimeLocation;->sendMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 90
    :cond_2
    instance-of p2, p2, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;

    if-eqz p2, :cond_3

    .line 91
    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocationManager$1;->this$0:Lio/rong/imlib/location/RealTimeLocationManager;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p4

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p4, v0}, Lio/rong/imlib/location/RealTimeLocationManager;->access$200(Lio/rong/imlib/location/RealTimeLocationManager;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocation;

    move-result-object p2

    .line 92
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p4

    const/4 v0, 0x6

    .line 93
    iput v0, p4, Landroid/os/Message;->what:I

    .line 94
    iput-object p1, p4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 95
    invoke-virtual {p2, p4}, Lio/rong/imlib/location/RealTimeLocation;->sendMessage(Landroid/os/Message;)V

    :cond_3
    :goto_0
    return p3
.end method
