.class Lio/rong/imlib/NativeClient$37;
.super Lio/rong/imlib/NativeObject$ReceiveMessageListener;
.source "NativeClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->setOnReceiveMessageListener(Lio/rong/imlib/NativeClient$OnReceiveMessageListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$listener:Lio/rong/imlib/NativeClient$OnReceiveMessageListener;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/NativeClient$OnReceiveMessageListener;)V
    .locals 0

    .line 2680
    iput-object p1, p0, Lio/rong/imlib/NativeClient$37;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$37;->val$listener:Lio/rong/imlib/NativeClient$OnReceiveMessageListener;

    invoke-direct {p0}, Lio/rong/imlib/NativeObject$ReceiveMessageListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceived(Lio/rong/imlib/NativeObject$Message;IZZI)V
    .locals 6

    .line 2684
    new-instance v1, Lio/rong/imlib/model/Message;

    invoke-direct {v1, p1}, Lio/rong/imlib/model/Message;-><init>(Lio/rong/imlib/NativeObject$Message;)V

    .line 2685
    iget-object v0, p0, Lio/rong/imlib/NativeClient$37;->this$0:Lio/rong/imlib/NativeClient;

    invoke-virtual {p1}, Lio/rong/imlib/NativeObject$Message;->getObjectName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imlib/NativeObject$Message;->getContent()[B

    move-result-object p1

    invoke-static {v0, v2, p1, v1}, Lio/rong/imlib/NativeClient;->access$800(Lio/rong/imlib/NativeClient;Ljava/lang/String;[BLio/rong/imlib/model/Message;)Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    .line 2686
    invoke-virtual {v1, p1}, Lio/rong/imlib/model/Message;->setContent(Lio/rong/imlib/model/MessageContent;)V

    .line 2687
    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    instance-of p1, p1, Lio/rong/message/DiscussionNotificationMessage;

    if-eqz p1, :cond_1

    .line 2689
    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    check-cast p1, Lio/rong/message/DiscussionNotificationMessage;

    .line 2690
    iget-object v0, p0, Lio/rong/imlib/NativeClient$37;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$1100(Lio/rong/imlib/NativeClient;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/message/DiscussionNotificationMessage;->getOperator()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lio/rong/message/DiscussionNotificationMessage;->getType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_0

    .line 2691
    invoke-virtual {p1}, Lio/rong/message/DiscussionNotificationMessage;->getExtension()Ljava/lang/String;

    move-result-object p1

    .line 2692
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ","

    .line 2693
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2694
    array-length v0, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 2695
    iget-object v4, p0, Lio/rong/imlib/NativeClient$37;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v4}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object v4

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Lio/rong/imlib/NativeObject;->RemoveMemberFromDiscussionSync(Ljava/lang/String;Ljava/lang/String;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2699
    :cond_0
    iget-object p1, p0, Lio/rong/imlib/NativeClient$37;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p1}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object p1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lio/rong/imlib/NativeClient$37$1;

    invoke-direct {v2, p0}, Lio/rong/imlib/NativeClient$37$1;-><init>(Lio/rong/imlib/NativeClient$37;)V

    invoke-virtual {p1, v0, v2}, Lio/rong/imlib/NativeObject;->GetDiscussionInfo(Ljava/lang/String;Lio/rong/imlib/NativeObject$DiscussionInfoListener;)V

    .line 2712
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/NativeClient$37;->val$listener:Lio/rong/imlib/NativeClient$OnReceiveMessageListener;

    if-eqz v0, :cond_2

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 2713
    invoke-interface/range {v0 .. v5}, Lio/rong/imlib/NativeClient$OnReceiveMessageListener;->onReceived(Lio/rong/imlib/model/Message;IZZI)V

    :cond_2
    return-void
.end method
