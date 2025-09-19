.class Lcom/yanhua/femv2/activity/TransLangActivity$7;
.super Ljava/lang/Object;
.source "TransLangActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TransLangActivity;->showLoadingDlg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/TransLangActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$7;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 306
    new-instance v0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$7;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 307
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->setCancelable(Z)V

    .line 308
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$7;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1002(Lcom/yanhua/femv2/activity/TransLangActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 309
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$7;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1000(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
