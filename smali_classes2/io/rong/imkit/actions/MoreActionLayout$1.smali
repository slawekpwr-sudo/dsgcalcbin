.class Lio/rong/imkit/actions/MoreActionLayout$1;
.super Ljava/lang/Object;
.source "MoreActionLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/actions/MoreActionLayout;->addActions(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/actions/MoreActionLayout;

.field final synthetic val$action:Lio/rong/imkit/actions/IClickActions;


# direct methods
.method constructor <init>(Lio/rong/imkit/actions/MoreActionLayout;Lio/rong/imkit/actions/IClickActions;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lio/rong/imkit/actions/MoreActionLayout$1;->this$0:Lio/rong/imkit/actions/MoreActionLayout;

    iput-object p2, p0, Lio/rong/imkit/actions/MoreActionLayout$1;->val$action:Lio/rong/imkit/actions/IClickActions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 76
    iget-object p1, p0, Lio/rong/imkit/actions/MoreActionLayout$1;->val$action:Lio/rong/imkit/actions/IClickActions;

    iget-object v0, p0, Lio/rong/imkit/actions/MoreActionLayout$1;->this$0:Lio/rong/imkit/actions/MoreActionLayout;

    invoke-static {v0}, Lio/rong/imkit/actions/MoreActionLayout;->access$000(Lio/rong/imkit/actions/MoreActionLayout;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/rong/imkit/actions/IClickActions;->onClick(Landroid/support/v4/app/Fragment;)V

    return-void
.end method
