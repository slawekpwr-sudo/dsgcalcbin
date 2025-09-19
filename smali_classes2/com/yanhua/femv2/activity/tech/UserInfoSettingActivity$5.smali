.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showActionSheet()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V
    .locals 0

    .line 294
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 297
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ".jpg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 300
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "camera"

    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object v0, v2, v3

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$202(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 301
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$200(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 302
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_0

    .line 303
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0, v3}, Landroid/content/ContentValues;-><init>(I)V

    .line 304
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$200(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "_data"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    :cond_0
    const-string v1, "output"

    .line 307
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 308
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const/16 v1, 0x4002

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 309
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$100(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)Lcom/yanhua/femv2/ui/ActionSheet;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dismiss()V

    return-void
.end method
