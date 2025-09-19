.class Lcom/yanhua/femv2/activity/TransLangActivity$8;
.super Ljava/lang/Object;
.source "TransLangActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TransLangActivity;->dismissDlg()V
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

    .line 314
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$8;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 317
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$8;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1000(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$8;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1000(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 318
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$8;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1000(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method
