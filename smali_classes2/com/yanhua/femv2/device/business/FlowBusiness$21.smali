.class Lcom/yanhua/femv2/device/business/FlowBusiness$21;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->showSureDialog(Ljava/lang/String;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$tip:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 3028
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->val$tip:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 3031
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_0

    .line 3032
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    new-instance v1, Landroid/app/Dialog;

    iget-object v2, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1100cc

    invoke-direct {v1, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2102(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 3034
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3035
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c017a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904a5

    .line 3036
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->val$tip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0900df

    .line 3037
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 3038
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10022d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f0900aa

    .line 3039
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 3040
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f10022c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 3041
    new-instance v3, Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$21$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$21;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3051
    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$21$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$21$2;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$21;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3058
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 3059
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 3060
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070496

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 3061
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3062
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 3063
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 3064
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$21;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method
