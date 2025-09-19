.class Lcom/yanhua/femv2/ui/CountDownDialog$5;
.super Ljava/lang/Object;
.source "CountDownDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/CountDownDialog;->dismiss()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/CountDownDialog;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/CountDownDialog;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog$5;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog$5;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/CountDownDialog;->access$101(Lcom/yanhua/femv2/ui/CountDownDialog;)V

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog$5;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/CountDownDialog;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    return-void
.end method
