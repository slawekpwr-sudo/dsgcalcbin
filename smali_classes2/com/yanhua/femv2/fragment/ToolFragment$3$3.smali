.class Lcom/yanhua/femv2/fragment/ToolFragment$3$3;
.super Ljava/lang/Object;
.source "ToolFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/ToolFragment$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment$3;)V
    .locals 0

    .line 498
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$3;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 501
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$3;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/MainActivity;->dismissProcessState()V

    .line 502
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$3;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$500(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method
