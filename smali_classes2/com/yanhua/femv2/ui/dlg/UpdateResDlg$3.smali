.class Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;
.super Ljava/lang/Object;
.source "UpdateResDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 75
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :try_start_0
    const-string v0, "versions"

    .line 77
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "updatereskey"

    .line 78
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/io/Serializable;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string v0, "updateSize"

    .line 79
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 81
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->dismiss()V

    .line 82
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 84
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
