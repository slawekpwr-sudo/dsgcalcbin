.class Lcom/yanhua/femv2/utils/DialogUtils$2;
.super Ljava/lang/Object;
.source "DialogUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/DialogUtils;->showTip(Landroid/content/Context;Ljava/lang/String;Landroid/text/Spanned;ZLcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/utils/DialogUtils;

.field final synthetic val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;

.field final synthetic val$content:Landroid/text/Spanned;

.field final synthetic val$inNeed:Z

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/utils/DialogUtils;ZLjava/lang/String;Landroid/text/Spanned;Lcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iput-boolean p2, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->val$inNeed:Z

    iput-object p3, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->val$title:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->val$content:Landroid/text/Spanned;

    iput-object p5, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 94
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->val$inNeed:Z

    if-nez v0, :cond_1

    .line 95
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    new-instance v1, Landroid/app/Dialog;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    const v3, 0x7f110212

    invoke-direct {v1, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v1, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    .line 96
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00d1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904d0

    .line 97
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0904c7

    .line 98
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f0904c5

    .line 99
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 100
    iget-object v4, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->val$title:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->val$content:Landroid/text/Spanned;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v1, v1, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->create()V

    .line 105
    new-instance v0, Lcom/yanhua/femv2/utils/DialogUtils$2$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/utils/DialogUtils$2$1;-><init>(Lcom/yanhua/femv2/utils/DialogUtils$2;)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$2;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method
