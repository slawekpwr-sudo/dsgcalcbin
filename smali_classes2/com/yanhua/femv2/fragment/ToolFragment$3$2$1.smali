.class Lcom/yanhua/femv2/fragment/ToolFragment$3$2$1;
.super Ljava/lang/Object;
.source "ToolFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/fragment/ToolFragment$3$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment$3$2;)V
    .locals 0

    .line 480
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2$1;->this$2:Lcom/yanhua/femv2/fragment/ToolFragment$3$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 483
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2$1;->this$2:Lcom/yanhua/femv2/fragment/ToolFragment$3$2;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$600(Lcom/yanhua/femv2/fragment/ToolFragment;)Lcom/yanhua/femv2/adapter/FunctionAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 484
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$3$2$1;->this$2:Lcom/yanhua/femv2/fragment/ToolFragment$3$2;

    iget-object p2, p2, Lcom/yanhua/femv2/fragment/ToolFragment$3$2;->this$1:Lcom/yanhua/femv2/fragment/ToolFragment$3;

    iget-object p2, p2, Lcom/yanhua/femv2/fragment/ToolFragment$3;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$800(Lcom/yanhua/femv2/fragment/ToolFragment;Lcom/yanhua/femv2/model/other/FunctionItem;)V

    return-void
.end method
