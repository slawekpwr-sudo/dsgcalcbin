.class Lio/rong/imkit/RongMessageItemLongClickActionManager$2;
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

    .line 99
    iput-object p1, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager$2;->this$0:Lio/rong/imkit/RongMessageItemLongClickActionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageItemLongClick(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Z
    .locals 1

    const-string v0, "clipboard"

    .line 102
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 103
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/RecallNotificationMessage;

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 106
    :cond_0
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p2

    check-cast p2, Lio/rong/message/TextMessage;

    invoke-virtual {p2}, Lio/rong/message/TextMessage;->getContent()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    return p1
.end method
