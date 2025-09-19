.class Lio/rong/imkit/RongMessageItemLongClickActionManager$5;
.super Ljava/lang/Object;
.source "RongMessageItemLongClickActionManager.java"

# interfaces
.implements Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongMessageItemLongClickActionManager;->initCommonMessageItemLongClickActions()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/RongMessageItemLongClickActionManager;


# direct methods
.method constructor <init>(Lio/rong/imkit/RongMessageItemLongClickActionManager;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager$5;->this$0:Lio/rong/imkit/RongMessageItemLongClickActionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageItemLongClick(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Z
    .locals 3

    .line 178
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    instance-of p1, p1, Lio/rong/message/VoiceMessage;

    if-eqz p1, :cond_0

    .line 179
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    check-cast p1, Lio/rong/message/VoiceMessage;

    invoke-virtual {p1}, Lio/rong/message/VoiceMessage;->getUri()Landroid/net/Uri;

    move-result-object p1

    .line 180
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/AudioPlayManager;->getPlayingUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    if-ne v0, p1, :cond_0

    .line 182
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/manager/AudioPlayManager;->stopPlay()V

    .line 186
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result p2

    aput p2, v1, v2

    const/4 p2, 0x0

    invoke-virtual {p1, v1, p2}, Lio/rong/imkit/RongIM;->deleteMessages([ILio/rong/imlib/RongIMClient$ResultCallback;)V

    return v0
.end method
