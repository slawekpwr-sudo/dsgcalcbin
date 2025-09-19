.class Lcom/yanhua/action_sheet/ActionSheet$2;
.super Ljava/lang/Object;
.source "ActionSheet.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/action_sheet/ActionSheet;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/action_sheet/ActionSheet;

.field final synthetic val$menuItemAdapter:Lcom/yanhua/action_sheet/MenuItemAdapter;


# direct methods
.method constructor <init>(Lcom/yanhua/action_sheet/ActionSheet;Lcom/yanhua/action_sheet/MenuItemAdapter;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/action_sheet/ActionSheet$2;->this$0:Lcom/yanhua/action_sheet/ActionSheet;

    iput-object p2, p0, Lcom/yanhua/action_sheet/ActionSheet$2;->val$menuItemAdapter:Lcom/yanhua/action_sheet/MenuItemAdapter;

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

    .line 81
    iget-object p1, p0, Lcom/yanhua/action_sheet/ActionSheet$2;->this$0:Lcom/yanhua/action_sheet/ActionSheet;

    invoke-static {p1}, Lcom/yanhua/action_sheet/ActionSheet;->access$000(Lcom/yanhua/action_sheet/ActionSheet;)Lcom/yanhua/action_sheet/MenuItemOnClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 82
    iget-object p1, p0, Lcom/yanhua/action_sheet/ActionSheet$2;->this$0:Lcom/yanhua/action_sheet/ActionSheet;

    invoke-static {p1}, Lcom/yanhua/action_sheet/ActionSheet;->access$000(Lcom/yanhua/action_sheet/ActionSheet;)Lcom/yanhua/action_sheet/MenuItemOnClickListener;

    move-result-object p1

    iget-object p4, p0, Lcom/yanhua/action_sheet/ActionSheet$2;->val$menuItemAdapter:Lcom/yanhua/action_sheet/MenuItemAdapter;

    invoke-virtual {p4, p3}, Lcom/yanhua/action_sheet/MenuItemAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/action_sheet/MenuItem;

    invoke-virtual {p1, p2, p3}, Lcom/yanhua/action_sheet/MenuItemOnClickListener;->onClickMenuItem(Landroid/view/View;Lcom/yanhua/action_sheet/MenuItem;)V

    .line 84
    :cond_0
    iget-object p1, p0, Lcom/yanhua/action_sheet/ActionSheet$2;->this$0:Lcom/yanhua/action_sheet/ActionSheet;

    invoke-virtual {p1}, Lcom/yanhua/action_sheet/ActionSheet;->dismiss()V

    return-void
.end method
