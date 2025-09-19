.class Lcom/yanhua/femv2/ui/CountDownDialog$4;
.super Ljava/lang/Object;
.source "CountDownDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/CountDownDialog;->show()V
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

    .line 89
    iput-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog$4;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog$4;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/CountDownDialog;->access$001(Lcom/yanhua/femv2/ui/CountDownDialog;)V

    .line 93
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog$4;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/CountDownDialog;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method
