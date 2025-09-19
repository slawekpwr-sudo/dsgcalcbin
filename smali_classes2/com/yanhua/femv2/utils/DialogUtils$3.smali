.class Lcom/yanhua/femv2/utils/DialogUtils$3;
.super Ljava/lang/Object;
.source "DialogUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/DialogUtils;->showChangeTip(Landroid/content/Context;Ljava/lang/String;Landroid/text/Spanned;Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/utils/DialogUtils;

.field final synthetic val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;

.field final synthetic val$spannableStringBuilder:Landroid/text/SpannableStringBuilder;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/utils/DialogUtils;Ljava/lang/String;Landroid/text/SpannableStringBuilder;Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iput-object p2, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->val$spannableStringBuilder:Landroid/text/SpannableStringBuilder;

    iput-object p4, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 129
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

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

    .line 135
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00d0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904cf

    .line 136
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0904c7

    .line 137
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f0904c8

    .line 138
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f0904d2

    .line 139
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 140
    iget-object v5, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->val$title:Ljava/lang/String;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->val$spannableStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v1, v1, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 143
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->create()V

    .line 145
    new-instance v0, Lcom/yanhua/femv2/utils/DialogUtils$3$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/utils/DialogUtils$3$1;-><init>(Lcom/yanhua/femv2/utils/DialogUtils$3;)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    new-instance v0, Lcom/yanhua/femv2/utils/DialogUtils$3$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/utils/DialogUtils$3$2;-><init>(Lcom/yanhua/femv2/utils/DialogUtils$3;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$3;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
