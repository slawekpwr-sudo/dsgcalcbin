.class Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$1;
.super Ljava/lang/Object;
.source "CSPullLeaveMsgItemProvider.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;->bindView(Landroid/view/View;ILio/rong/message/CSPullLeaveMessage;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;

.field final synthetic val$message:Lio/rong/imkit/model/UIMessage;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$1;->this$0:Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;

    iput-object p2, p0, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 51
    iget-object v0, p0, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$1;->this$0:Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;

    iget-object v1, p0, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-static {v0, p1, v1}, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;->access$000(Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method
