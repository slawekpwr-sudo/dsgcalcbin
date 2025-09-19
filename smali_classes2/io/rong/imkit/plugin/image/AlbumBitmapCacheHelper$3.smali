.class Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;
.super Ljava/lang/Object;
.source "AlbumBitmapCacheHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->decodeBitmapFromPath(Ljava/lang/String;IILio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;[Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$height:I

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$width:I


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;Ljava/lang/String;IILandroid/os/Handler;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    iput-object p2, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$path:Ljava/lang/String;

    iput p3, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$width:I

    iput p4, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$height:I

    iput-object p5, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 163
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->access$000(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->access$100(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Landroid/support/v4/util/LruCache;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 168
    :cond_0
    iget v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$width:I

    const/4 v1, 0x0

    const-string v2, "_"

    if-eqz v0, :cond_9

    iget v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$height:I

    if-nez v0, :cond_1

    goto/16 :goto_5

    .line 178
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$path:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$width:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$height:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/rong/imkit/utilities/RongUtils;->md5(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 180
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    invoke-static {v4}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->access$300(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Landroid/content/Context;

    move-result-object v4

    const-string v5, "image"

    invoke-static {v4, v5}, Lio/rong/common/FileUtils;->getInternalCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".temp"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 181
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$path:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 182
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 184
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    cmp-long v7, v5, v3

    if-gtz v7, :cond_2

    .line 185
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v1

    :goto_0
    if-nez v3, :cond_6

    .line 189
    :try_start_0
    iget-object v3, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    iget-object v4, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$path:Ljava/lang/String;

    iget v5, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$width:I

    iget v6, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$height:I

    invoke-static {v3, v4, v5, v6}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->access$200(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :goto_1
    if-eqz v1, :cond_4

    .line 193
    iget-object v3, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    invoke-static {v3}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->access$100(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Landroid/support/v4/util/LruCache;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 194
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-le v3, v4, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    :goto_2
    invoke-static {v1, v3}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->centerSquareScaleBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_4
    if-eqz v1, :cond_a

    .line 198
    :try_start_1
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 199
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_5

    .line 200
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    goto :goto_3

    .line 202
    :cond_5
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 203
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    .line 205
    :goto_3
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 206
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 207
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 208
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 209
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 210
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_1
    move-exception v0

    .line 214
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    :catch_2
    move-exception v0

    .line 212
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_6

    .line 219
    :cond_6
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->access$100(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Landroid/support/v4/util/LruCache;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 220
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-le v0, v1, :cond_7

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    goto :goto_4

    :cond_7
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    :goto_4
    invoke-static {v3, v0}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->centerSquareScaleBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_6

    :cond_8
    move-object v1, v3

    goto :goto_6

    .line 170
    :cond_9
    :goto_5
    :try_start_2
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    iget-object v3, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$path:Ljava/lang/String;

    iget v4, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$width:I

    iget v5, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$height:I

    invoke-static {v0, v3, v4, v5}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->access$200(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_6

    :catch_3
    move-exception v0

    .line 172
    invoke-virtual {v0}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    :cond_a
    :goto_6
    if-eqz v1, :cond_b

    .line 224
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->access$100(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Landroid/support/v4/util/LruCache;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 225
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->this$0:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->access$100(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Landroid/support/v4/util/LruCache;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$width:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$height:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/support/v4/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    :cond_b
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 227
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 228
    iget-object v1, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;->val$handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_c
    :goto_7
    return-void
.end method
