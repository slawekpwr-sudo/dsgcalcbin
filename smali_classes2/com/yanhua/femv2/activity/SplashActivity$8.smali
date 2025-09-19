.class Lcom/yanhua/femv2/activity/SplashActivity$8;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->progress(JIIILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;

.field final synthetic val$currentFileIndex:I

.field final synthetic val$loadedSize:J

.field final synthetic val$percent:I

.field final synthetic val$totalFileCount:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;IJII)V
    .locals 0

    .line 546
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->val$percent:I

    iput-wide p3, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->val$loadedSize:J

    iput p5, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->val$currentFileIndex:I

    iput p6, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->val$totalFileCount:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 550
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$600(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->val$percent:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 551
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    iget v3, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->val$percent:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "%d%%"

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 552
    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/SplashActivity;->access$700(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 554
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1300(Lcom/yanhua/femv2/activity/SplashActivity;)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_0

    .line 555
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1000(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    iget-wide v5, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->val$loadedSize:J

    const-string v3, "MB"

    .line 556
    invoke-static {v5, v6, v3}, Lcom/yanhua/femv2/utils/Util;->getSizeFormat(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    .line 557
    invoke-static {v3}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1400(Lcom/yanhua/femv2/activity/SplashActivity;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    const-string v1, "%s/%s"

    .line 555
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 559
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1000(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v2, v2, [Ljava/lang/Object;

    iget v5, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->val$currentFileIndex:I

    .line 560
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v4

    iget v4, p0, Lcom/yanhua/femv2/activity/SplashActivity$8;->val$totalFileCount:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v1

    const-string v1, "%d/%d"

    .line 559
    invoke-static {v3, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
