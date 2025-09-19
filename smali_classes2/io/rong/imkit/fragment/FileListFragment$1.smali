.class Lio/rong/imkit/fragment/FileListFragment$1;
.super Landroid/os/AsyncTask;
.source "FileListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/FileListFragment;->loadFileList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/io/File;",
        "Ljava/lang/Void;",
        "Ljava/util/List<",
        "Lio/rong/imkit/model/FileInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/FileListFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/FileListFragment;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 167
    check-cast p1, [Ljava/io/File;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/FileListFragment$1;->doInBackground([Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/io/File;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lio/rong/imkit/model/FileInfo;",
            ">;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    const-string v1, ""

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$302(Lio/rong/imkit/fragment/FileListFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 181
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 182
    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/FileListFragment;->access$100(Lio/rong/imkit/fragment/FileListFragment;)I

    move-result v1

    const/16 v2, 0xc9

    if-ne v1, v2, :cond_0

    const/4 v0, 0x0

    .line 183
    aget-object p1, p1, v0

    sget-object v0, Lio/rong/imkit/utils/FileTypeUtils;->ALL_FOLDER_AND_FILES_FILTER:Ljava/io/FileFilter;

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    .line 184
    invoke-static {p1}, Lio/rong/imkit/utils/FileTypeUtils;->getFileInfosFromFileArray([Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_0

    .line 185
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$100(Lio/rong/imkit/fragment/FileListFragment;)I

    move-result p1

    const/16 v1, 0xc8

    if-ne p1, v1, :cond_5

    .line 186
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$402(Lio/rong/imkit/fragment/FileListFragment;Ljava/io/File;)Ljava/io/File;

    .line 187
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$500(Lio/rong/imkit/fragment/FileListFragment;)I

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_3

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    goto :goto_0

    .line 201
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$400(Lio/rong/imkit/fragment/FileListFragment;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lio/rong/imkit/utils/FileTypeUtils;->getOtherFilesInfo(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 202
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    sget v2, Lio/rong/imkit/R$string;->rc_fr_file_category_title_other:I

    invoke-virtual {v1, v2}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$302(Lio/rong/imkit/fragment/FileListFragment;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 197
    :cond_2
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$400(Lio/rong/imkit/fragment/FileListFragment;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lio/rong/imkit/utils/FileTypeUtils;->getAudioFilesInfo(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 198
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    sget v2, Lio/rong/imkit/R$string;->rc_fr_file_category_title_audio:I

    invoke-virtual {v1, v2}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$302(Lio/rong/imkit/fragment/FileListFragment;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 193
    :cond_3
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$400(Lio/rong/imkit/fragment/FileListFragment;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lio/rong/imkit/utils/FileTypeUtils;->getVideoFilesInfo(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 194
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    sget v2, Lio/rong/imkit/R$string;->rc_fr_file_category_title_video:I

    invoke-virtual {v1, v2}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$302(Lio/rong/imkit/fragment/FileListFragment;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 189
    :cond_4
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$400(Lio/rong/imkit/fragment/FileListFragment;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lio/rong/imkit/utils/FileTypeUtils;->getTextFilesInfo(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 190
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    sget v2, Lio/rong/imkit/R$string;->rc_fr_file_category_title_text:I

    invoke-virtual {v1, v2}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$302(Lio/rong/imkit/fragment/FileListFragment;Ljava/lang/String;)Ljava/lang/String;

    :cond_5
    :goto_0
    if-nez v0, :cond_6

    .line 207
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1

    .line 209
    :cond_6
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment$1;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 210
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1

    .line 212
    :cond_7
    new-instance p1, Lio/rong/imkit/utils/FileTypeUtils$FileNameComparator;

    invoke-direct {p1}, Lio/rong/imkit/utils/FileTypeUtils$FileNameComparator;-><init>()V

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 213
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$000(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/LoadingDialogFragment;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 214
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$000(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/LoadingDialogFragment;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/LoadingDialogFragment;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_8
    return-object v0

    :catch_0
    nop

    .line 217
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$000(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/LoadingDialogFragment;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 218
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/FileListFragment;->access$000(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/LoadingDialogFragment;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/LoadingDialogFragment;->dismiss()V

    .line 219
    :cond_9
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 225
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$602(Lio/rong/imkit/fragment/FileListFragment;Landroid/os/AsyncTask;)Landroid/os/AsyncTask;

    .line 226
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/FileListFragment;->access$000(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/LoadingDialogFragment;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 227
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/FileListFragment;->access$000(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/LoadingDialogFragment;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/widget/LoadingDialogFragment;->dismiss()V

    .line 228
    :cond_0
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 167
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/FileListFragment$1;->onPostExecute(Ljava/util/List;)V

    return-void
.end method

.method protected onPostExecute(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imkit/model/FileInfo;",
            ">;)V"
        }
    .end annotation

    .line 233
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/FileListFragment;->access$700(Lio/rong/imkit/fragment/FileListFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 234
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/FileListFragment;->access$800(Lio/rong/imkit/fragment/FileListFragment;)Landroid/widget/ListView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 235
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$602(Lio/rong/imkit/fragment/FileListFragment;Landroid/os/AsyncTask;)Landroid/os/AsyncTask;

    .line 237
    :try_start_0
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v0, p1}, Lio/rong/imkit/fragment/FileListFragment;->access$902(Lio/rong/imkit/fragment/FileListFragment;Ljava/util/List;)Ljava/util/List;

    .line 238
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/FileListFragment;->access$900(Lio/rong/imkit/fragment/FileListFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 239
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/FileListFragment;->access$300(Lio/rong/imkit/fragment/FileListFragment;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$1000(Lio/rong/imkit/fragment/FileListFragment;Ljava/lang/String;)V

    return-void

    .line 242
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    new-instance v1, Lio/rong/imkit/widget/adapter/FileListAdapter;

    iget-object v2, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-virtual {v2}, Lio/rong/imkit/fragment/FileListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v3}, Lio/rong/imkit/fragment/FileListFragment;->access$900(Lio/rong/imkit/fragment/FileListFragment;)Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v4}, Lio/rong/imkit/fragment/FileListFragment;->access$1200(Lio/rong/imkit/fragment/FileListFragment;)Ljava/util/HashSet;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lio/rong/imkit/widget/adapter/FileListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/util/HashSet;)V

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$1102(Lio/rong/imkit/fragment/FileListFragment;Lio/rong/imkit/widget/adapter/FileListAdapter;)Lio/rong/imkit/widget/adapter/FileListAdapter;

    .line 243
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/FileListFragment;->access$1100(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/adapter/FileListAdapter;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/FileListFragment;->access$1300(Lio/rong/imkit/fragment/FileListFragment;Lio/rong/imkit/widget/adapter/FileListAdapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 245
    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/rong/imkit/fragment/FileListFragment;->access$1000(Lio/rong/imkit/fragment/FileListFragment;Ljava/lang/String;)V

    .line 247
    :goto_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 170
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/FileListFragment;->access$000(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/LoadingDialogFragment;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-virtual {v1}, Lio/rong/imkit/fragment/FileListFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/LoadingDialogFragment;->show(Landroid/support/v4/app/FragmentManager;)V

    .line 171
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/FileListFragment;->access$100(Lio/rong/imkit/fragment/FileListFragment;)I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    .line 172
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment$1;->this$0:Lio/rong/imkit/fragment/FileListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/FileListFragment;->access$200(Lio/rong/imkit/fragment/FileListFragment;)V

    .line 174
    :cond_0
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method
