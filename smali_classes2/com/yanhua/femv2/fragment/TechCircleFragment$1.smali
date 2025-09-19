.class Lcom/yanhua/femv2/fragment/TechCircleFragment$1;
.super Ljava/lang/Object;
.source "TechCircleFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/TechCircleFragment;->initView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$1;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 137
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$1;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$000(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/lang/String;)V

    return-void
.end method
