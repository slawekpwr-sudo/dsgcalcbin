.class Lcom/yanhua/femv2/utils/DialogUtils$4;
.super Ljava/lang/Object;
.source "DialogUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/DialogUtils;->showLoadTip(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/utils/DialogUtils;

.field final synthetic val$content:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/utils/DialogUtils;Ljava/lang/String;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iput-object p2, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->val$content:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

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

    .line 175
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0093

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 176
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    const v2, 0x7f0901b0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/DialogUtils;->access$002(Lcom/yanhua/femv2/utils/DialogUtils;Landroid/widget/ImageView;)Landroid/widget/ImageView;

    const v1, 0x7f0901b1

    .line 177
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 178
    iget-object v2, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->val$content:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    iget-object v1, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v1, v1, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 180
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 181
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->create()V

    .line 182
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 183
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$4;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/DialogUtils;->access$000(Lcom/yanhua/femv2/utils/DialogUtils;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    return-void
.end method
