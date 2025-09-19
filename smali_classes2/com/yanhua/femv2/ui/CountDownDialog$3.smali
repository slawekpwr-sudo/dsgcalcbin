.class Lcom/yanhua/femv2/ui/CountDownDialog$3;
.super Ljava/lang/Object;
.source "CountDownDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/CountDownDialog;->setTip(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

.field final synthetic val$tip:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/CountDownDialog;Ljava/lang/String;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog$3;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/CountDownDialog$3;->val$tip:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog$3;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/CountDownDialog;->mTipTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/CountDownDialog$3;->val$tip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
