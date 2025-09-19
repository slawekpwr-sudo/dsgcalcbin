.class Lcom/yanhua/femv2/fragment/ToolFragment$3$2;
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

.field final synthetic val$functionList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment$3;Ljava/util/List;)V
    .locals 0

    .line 472
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->val$functionList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 475
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/MainActivity;->dismissProcessState()V

    .line 476
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->val$functionList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 477
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    new-instance v1, Lcom/yanhua/femv2/adapter/FunctionAdapter;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v2, v2, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v2}, Lcom/yanhua/femv2/fragment/ToolFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->val$functionList:Ljava/util/List;

    invoke-direct {v1, v2, v3}, Lcom/yanhua/femv2/adapter/FunctionAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$602(Lcom/yanhua/femv2/fragment/ToolFragment;Lcom/yanhua/femv2/adapter/FunctionAdapter;)Lcom/yanhua/femv2/adapter/FunctionAdapter;

    .line 478
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$700(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/GridView;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$600(Lcom/yanhua/femv2/fragment/ToolFragment;)Lcom/yanhua/femv2/adapter/FunctionAdapter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 479
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$700(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/GridView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/GridView;->deferNotifyDataSetChanged()V

    .line 480
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$700(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/GridView;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/ToolFragment$3$2$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/ToolFragment$3$2$1;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment$3$2;)V

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 487
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$500(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$500(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 488
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$500(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 491
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$500(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method
