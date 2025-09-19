.class Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$2;
.super Ljava/lang/Object;
.source "UpdateResInfo.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$2;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 107
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$2;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->updateRes2()V

    return-void
.end method
