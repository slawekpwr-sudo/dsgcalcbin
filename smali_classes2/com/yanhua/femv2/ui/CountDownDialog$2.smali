.class Lcom/yanhua/femv2/ui/CountDownDialog$2;
.super Ljava/lang/Object;
.source "CountDownDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/CountDownDialog;->initView()V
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

    .line 66
    iput-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog$2;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 69
    iget-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog$2;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/CountDownDialog;->dismiss()V

    .line 70
    iget-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog$2;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/CountDownDialog;->mContext:Landroid/content/Context;

    instance-of p1, p1, Landroid/app/Activity;

    if-eqz p1, :cond_0

    .line 71
    iget-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog$2;->this$0:Lcom/yanhua/femv2/ui/CountDownDialog;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/CountDownDialog;->mContext:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method
