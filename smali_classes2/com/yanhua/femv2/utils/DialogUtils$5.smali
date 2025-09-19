.class Lcom/yanhua/femv2/utils/DialogUtils$5;
.super Ljava/lang/Object;
.source "DialogUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/DialogUtils;->hideTip()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/utils/DialogUtils;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/utils/DialogUtils;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$5;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 197
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$5;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/DialogUtils;->access$000(Lcom/yanhua/femv2/utils/DialogUtils;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 198
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$5;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$5;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/DialogUtils;->access$000(Lcom/yanhua/femv2/utils/DialogUtils;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    .line 200
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$5;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/DialogUtils;->access$002(Lcom/yanhua/femv2/utils/DialogUtils;Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 204
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$5;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    .line 205
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$5;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 206
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$5;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iget-object v0, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 207
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils$5;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iput-object v1, v0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    :cond_1
    return-void
.end method
