.class Lcom/yanhua/femv2/device/business/FlowBusiness$14;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->showVersionDialog(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$btnContent:[Ljava/lang/String;

.field final synthetic val$dataArray:[Ljava/lang/String;

.field final synthetic val$tip:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 2712
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->val$tip:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->val$btnContent:[Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->val$dataArray:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 2715
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1000(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    .line 2716
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1100(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    .line 2717
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    new-instance v1, Landroid/app/Dialog;

    iget-object v2, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v1, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1202(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 2718
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0092

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904ae

    .line 2719
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f090234

    .line 2720
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    const v3, 0x7f090092

    .line 2721
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    const v4, 0x7f090093

    .line 2722
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    const v5, 0x7f090094

    .line 2723
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    .line 2724
    new-instance v6, Lcom/yanhua/femv2/device/business/FlowBusiness$14$1;

    invoke-direct {v6, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$14$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$14;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2731
    new-instance v6, Lcom/yanhua/femv2/device/business/FlowBusiness$14$2;

    invoke-direct {v6, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$14$2;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$14;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2738
    new-instance v6, Lcom/yanhua/femv2/device/business/FlowBusiness$14$3;

    invoke-direct {v6, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$14$3;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$14;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2745
    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->val$tip:Ljava/lang/String;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x3

    new-array v1, v1, [Landroid/widget/Button;

    const/4 v6, 0x0

    aput-object v3, v1, v6

    const/4 v3, 0x1

    aput-object v4, v1, v3

    const/4 v3, 0x2

    aput-object v5, v1, v3

    const/4 v3, 0x0

    .line 2747
    :goto_0
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->val$btnContent:[Ljava/lang/String;

    array-length v5, v4

    if-ge v3, v5, :cond_0

    .line 2748
    aget-object v5, v1, v3

    aget-object v4, v4, v3

    invoke-virtual {v5, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2749
    aget-object v4, v1, v3

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setVisibility(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2751
    :cond_0
    new-instance v1, Landroid/widget/ArrayAdapter;

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v4, 0x7f0c00ca

    const v5, 0x7f090417

    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->val$dataArray:[Ljava/lang/String;

    invoke-direct {v1, v3, v4, v5, v6}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;II[Ljava/lang/Object;)V

    .line 2752
    invoke-virtual {v2, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 2753
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1200(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2754
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1200(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    .line 2755
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 2756
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$14;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1200(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
