.class Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;
.super Ljava/lang/Object;
.source "HelpDetailForLocalFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->onResult()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

.field final synthetic val$RelationPathtmp:Ljava/lang/String;

.field final synthetic val$desc:Ljava/lang/String;

.field final synthetic val$descFilePathRelation:Ljava/lang/String;

.field final synthetic val$j:I

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$descFilePathRelation:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$desc:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$RelationPathtmp:Ljava/lang/String;

    iput p5, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$j:I

    iput p6, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$type:I

    iput-object p7, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 134
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$descFilePathRelation:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/LocalResManager;->checkResSyn(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 136
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$desc:Ljava/lang/String;

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$desc:Ljava/lang/String;

    const-string v1, ".jpg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$desc:Ljava/lang/String;

    const-string v1, ".bmp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "CCDP_Web"

    .line 137
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 138
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Business/images/carType/img/"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$RelationPathtmp:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$desc:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 137
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 139
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 142
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$000(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Landroid/util/SparseArray;

    move-result-object v1

    iget v2, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$j:I

    new-instance v3, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    iget v4, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$type:I

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$name:Ljava/lang/String;

    invoke-direct {v3, v4, v0, v5}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;-><init>(ILandroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 144
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$300(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$000(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 145
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 146
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1$1;-><init>(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 158
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e005f

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 159
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$000(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Landroid/util/SparseArray;

    move-result-object v1

    iget v2, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$j:I

    new-instance v3, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    iget v4, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$type:I

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->val$name:Ljava/lang/String;

    invoke-direct {v3, v4, v0, v5}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;-><init>(ILandroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 160
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$300(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPagerFragment;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$000(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 161
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;->this$1:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1$2;-><init>(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_3
    :goto_0
    return-void
.end method
