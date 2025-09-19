.class Lcom/yanhua/femv2/activity/SplashActivity$10;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->onCopyStart(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;

.field final synthetic val$allSize:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;I)V
    .locals 0

    .line 608
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->val$allSize:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 611
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$500(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 612
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$600(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 613
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$700(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v2, "0%"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 614
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$800(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    .line 615
    invoke-static {v7}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1100(Lcom/yanhua/femv2/activity/SplashActivity;)I

    move-result v7

    add-int/2addr v7, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v1

    iget-object v7, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v7}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1200(Lcom/yanhua/femv2/activity/SplashActivity;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v3

    const-string v3, "%d/%d"

    invoke-static {v5, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v4, v1

    const v1, 0x7f1000f2

    .line 614
    invoke-virtual {v2, v1, v4}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 616
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iget v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->val$allSize:I

    int-to-long v1, v1

    const-string v3, "MB"

    invoke-static {v1, v2, v3}, Lcom/yanhua/femv2/utils/Util;->getSizeFormat(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1402(Lcom/yanhua/femv2/activity/SplashActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 617
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1000(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 621
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iget v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$10;->val$allSize:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->access$902(Lcom/yanhua/femv2/activity/SplashActivity;J)J

    return-void
.end method
