.class Lcom/yanhua/femv2/utils/ToastUtil$3;
.super Ljava/lang/Object;
.source "ToastUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$msg:Ljava/lang/String;

.field final synthetic val$showTime:I


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;I)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/yanhua/femv2/utils/ToastUtil$3;->val$msg:Ljava/lang/String;

    iput-object p2, p0, Lcom/yanhua/femv2/utils/ToastUtil$3;->val$context:Landroid/content/Context;

    iput p3, p0, Lcom/yanhua/femv2/utils/ToastUtil$3;->val$showTime:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 49
    invoke-static {}, Lcom/yanhua/femv2/utils/ToastUtil;->access$000()Landroid/widget/Toast;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 50
    invoke-static {}, Lcom/yanhua/femv2/utils/ToastUtil;->access$000()Landroid/widget/Toast;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/utils/ToastUtil$3;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/utils/ToastUtil$3;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/utils/ToastUtil$3;->val$msg:Ljava/lang/String;

    iget v2, p0, Lcom/yanhua/femv2/utils/ToastUtil$3;->val$showTime:I

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToastUtil;->access$002(Landroid/widget/Toast;)Landroid/widget/Toast;

    .line 54
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/utils/ToastUtil;->access$000()Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
