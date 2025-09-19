.class Lcom/yanhua/femv2/activity/SplashActivity$14$1;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/SplashActivity$14;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity$14;)V
    .locals 0

    .line 803
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$14$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 806
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$14$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$14;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$14$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$14;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1100(Lcom/yanhua/femv2/activity/SplashActivity;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x64

    int-to-long v1, v1

    iget-object v3, p0, Lcom/yanhua/femv2/activity/SplashActivity$14$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$14;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/SplashActivity;->access$900(Lcom/yanhua/femv2/activity/SplashActivity;)J

    move-result-wide v3

    div-long/2addr v1, v3

    long-to-int v2, v1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$14$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$14;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/yanhua/femv2/activity/SplashActivity$14$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$14;

    iget-object v7, v7, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    .line 807
    invoke-static {v7}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1100(Lcom/yanhua/femv2/activity/SplashActivity;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v6, v8

    iget-object v7, p0, Lcom/yanhua/femv2/activity/SplashActivity$14$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$14;

    iget-object v7, v7, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v7}, Lcom/yanhua/femv2/activity/SplashActivity;->access$900(Lcom/yanhua/femv2/activity/SplashActivity;)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v6, v3

    const-string v3, "%d/%d"

    invoke-static {v5, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v4, v8

    const v3, 0x7f1003df

    .line 806
    invoke-virtual {v1, v3, v4}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1600(Lcom/yanhua/femv2/activity/SplashActivity;ILjava/lang/String;)V

    return-void
.end method
