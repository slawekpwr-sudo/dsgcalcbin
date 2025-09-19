.class Lcom/yanhua/femv2/ui/dlg/Input2Dlg$3;
.super Ljava/lang/Object;
.source "Input2Dlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/Input2Dlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/Input2Dlg;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/Input2Dlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 119
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/Input2Dlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/Input2Dlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->cancelTap()V

    return-void
.end method
