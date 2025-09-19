.class Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;
.super Ljava/lang/Object;
.source "HexDevConnTypeFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->onResult()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;

.field final synthetic val$desc:Ljava/lang/String;

.field final synthetic val$descFilePath:Ljava/lang/String;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->this$1:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$desc:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$descFilePath:Ljava/lang/String;

    iput p4, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onProgress(I)V
    .locals 0

    return-void
.end method

.method public onResult()V
    .locals 8

    .line 149
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$desc:Ljava/lang/String;

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$desc:Ljava/lang/String;

    const-string v2, ".jpg"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$desc:Ljava/lang/String;

    const-string v2, ".bmp"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 151
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$descFilePath:Ljava/lang/String;

    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    move-object v7, v3

    move-object v3, v2

    move-object v2, v7

    goto :goto_2

    .line 153
    :cond_2
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$descFilePath:Ljava/lang/String;

    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 155
    :goto_2
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->this$1:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;

    iget-object v4, v4, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v4}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$400(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Landroid/util/SparseArray;

    move-result-object v4

    iget v5, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$j:I

    new-instance v6, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    invoke-direct {v6, v0, v2, v3}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;-><init>(ILandroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-virtual {v4, v5, v6}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->this$1:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$600(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    move-result-object v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->val$j:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->this$1:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->val$list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 158
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->this$1:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$600(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;->this$1:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$400(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;->resetData(Landroid/util/SparseArray;)V

    :cond_3
    return-void
.end method
