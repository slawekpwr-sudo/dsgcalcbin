.class Lio/rong/imkit/RongMessageItemLongClickActionManager$4;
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

    .line 122
    iput-object p1, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager$4;->this$0:Lio/rong/imkit/RongMessageItemLongClickActionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageItemLongClick(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Z
    .locals 3

    .line 125
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager$4;->this$0:Lio/rong/imkit/RongMessageItemLongClickActionManager;

    invoke-static {v2, p1, p2}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->access$200(Lio/rong/imkit/RongMessageItemLongClickActionManager;Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/rong/imkit/RongIM;->recallMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
