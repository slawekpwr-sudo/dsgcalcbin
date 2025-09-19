.class Lcom/yanhua/femv2/ui/DialogUtil$1;
.super Ljava/lang/Object;
.source "DialogUtil.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/DialogUtil$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/DialogUtil;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/DialogUtil;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/DialogUtil;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil$1;->this$0:Lcom/yanhua/femv2/ui/DialogUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil$1;->this$0:Lcom/yanhua/femv2/ui/DialogUtil;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/DialogUtil;->access$000(Lcom/yanhua/femv2/ui/DialogUtil;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
