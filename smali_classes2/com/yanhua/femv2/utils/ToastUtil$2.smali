.class Lcom/yanhua/femv2/utils/ToastUtil$2;
.super Ljava/lang/Object;
.source "ToastUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/ToastUtil;->showLongMessage(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/yanhua/femv2/utils/ToastUtil$2;->val$msg:Ljava/lang/String;

    iput-object p2, p0, Lcom/yanhua/femv2/utils/ToastUtil$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 34
    invoke-static {}, Lcom/yanhua/femv2/utils/ToastUtil;->access$000()Landroid/widget/Toast;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 35
    invoke-static {}, Lcom/yanhua/femv2/utils/ToastUtil;->access$000()Landroid/widget/Toast;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/utils/ToastUtil$2;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 37
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/utils/ToastUtil$2;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/utils/ToastUtil$2;->val$msg:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToastUtil;->access$002(Landroid/widget/Toast;)Landroid/widget/Toast;

    .line 39
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/utils/ToastUtil;->access$000()Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
