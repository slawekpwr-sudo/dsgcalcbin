.class Lcom/yanhua/femv2/fragment/HexMainFragment$4;
.super Ljava/lang/Object;
.source "HexMainFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexMainFragment;->exeBlockSelectFun(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V
    .locals 0

    .line 729
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    const/4 v0, 0x1

    if-ne v0, p2, :cond_0

    .line 733
    check-cast p1, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->getFirstInputValue()Ljava/lang/String;

    move-result-object p2

    .line 734
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->getSecondInputValue()Ljava/lang/String;

    move-result-object p1

    .line 735
    sget-object v1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p2, v3, v4

    aput-object p1, v3, v0

    const-string v5, "%s-%s"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 736
    invoke-static {p2}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/Utility;->bs2int([B)I

    move-result p2

    .line 737
    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/Utility;->bs2int([B)I

    move-result p1

    .line 738
    sget-object v1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    const-string v4, "%d-%d"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    mul-int/lit8 p2, p2, 0x2

    invoke-static {v1, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$302(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I

    .line 740
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    mul-int/lit8 p1, p1, 0x2

    invoke-static {p2, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$402(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I

    .line 741
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$502(Lcom/yanhua/femv2/fragment/HexMainFragment;Z)Z

    .line 742
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$600(Lcom/yanhua/femv2/fragment/HexMainFragment;)Lcom/yanhua/femv2/adapter/HexAdapter;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$300(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result p2

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$400(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->setSelectedBlock(II)V

    .line 743
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$300(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result p2

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$400(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$700(Lcom/yanhua/femv2/fragment/HexMainFragment;II)V

    goto :goto_0

    .line 745
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$800(Lcom/yanhua/femv2/fragment/HexMainFragment;)V

    :goto_0
    return-void
.end method
