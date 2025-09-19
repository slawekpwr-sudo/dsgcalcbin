.class Lcom/yanhua/femv2/activity/SplashActivity$19;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->checkForUnzipResource()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;)V
    .locals 0

    .line 954
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$19;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 957
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$19;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const v1, 0x7f100579

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$19;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const-wide/16 v3, -0x1

    invoke-virtual {v0, v1, v3, v4, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->showErrDlg(Ljava/lang/String;JLcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    return-void
.end method
