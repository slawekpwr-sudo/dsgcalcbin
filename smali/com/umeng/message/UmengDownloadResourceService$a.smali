.class Lcom/umeng/message/UmengDownloadResourceService$a;
.super Landroid/os/AsyncTask;
.source "UmengDownloadResourceService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/UmengDownloadResourceService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field a:Lcom/umeng/message/entity/UMessage;

.field b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field c:I

.field final synthetic d:Lcom/umeng/message/UmengDownloadResourceService;


# direct methods
.method public constructor <init>(Lcom/umeng/message/UmengDownloadResourceService;Lcom/umeng/message/entity/UMessage;I)V
    .locals 1

    .line 163
    iput-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    .line 164
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 165
    iput-object p2, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->a:Lcom/umeng/message/entity/UMessage;

    .line 166
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->b:Ljava/util/ArrayList;

    .line 167
    invoke-virtual {p2}, Lcom/umeng/message/entity/UMessage;->isLargeIconFromInternet()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 168
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->b:Ljava/util/ArrayList;

    iget-object v0, p2, Lcom/umeng/message/entity/UMessage;->img:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    :cond_0
    invoke-virtual {p2}, Lcom/umeng/message/entity/UMessage;->isSoundFromInternet()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 171
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->b:Ljava/util/ArrayList;

    iget-object v0, p2, Lcom/umeng/message/entity/UMessage;->sound:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    :cond_1
    iget-object p1, p2, Lcom/umeng/message/entity/UMessage;->bar_image:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 174
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->b:Ljava/util/ArrayList;

    iget-object v0, p2, Lcom/umeng/message/entity/UMessage;->bar_image:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    :cond_2
    iget-object p1, p2, Lcom/umeng/message/entity/UMessage;->expand_image:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 177
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->b:Ljava/util/ArrayList;

    iget-object p2, p2, Lcom/umeng/message/entity/UMessage;->expand_image:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    :cond_3
    iput p3, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->c:I

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 7

    .line 185
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 186
    invoke-virtual {p0, v2}, Lcom/umeng/message/UmengDownloadResourceService$a;->a(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "download fail:"

    aput-object v6, v4, v5

    aput-object v2, v4, v0

    const-string v2, "DownloadResourceService"

    .line 188
    invoke-static {v2, v4}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    and-int/2addr v1, v3

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    .line 192
    iget p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->c:I

    if-gtz p1, :cond_3

    .line 193
    :cond_2
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object p1

    .line 194
    invoke-static {p1}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->a:Lcom/umeng/message/entity/UMessage;

    iget-object v0, v0, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/message/MessageSharedPrefs;->setResourceDownloaded(Ljava/lang/String;)V

    .line 196
    :cond_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected a(Ljava/lang/Boolean;)V
    .locals 4

    .line 201
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 202
    iget-object v0, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {v0}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->a:Lcom/umeng/message/entity/UMessage;

    iget-object v1, v1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 203
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_1

    iget p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->c:I

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "download failed:"

    aput-object v2, p1, v1

    .line 214
    iget-object v1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->a:Lcom/umeng/message/entity/UMessage;

    iget-object v1, v1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    aput-object v1, p1, v0

    const-string v0, "DownloadResourceService"

    invoke-static {v0, p1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 215
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {p1}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_2

    .line 217
    :try_start_0
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-virtual {p1}, Lcom/umeng/message/UmengDownloadResourceService;->stopSelf()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 204
    :cond_1
    :goto_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object p1

    .line 205
    iget-object v1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->a:Lcom/umeng/message/entity/UMessage;

    invoke-virtual {v1}, Lcom/umeng/message/entity/UMessage;->getRaw()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    .line 206
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/umeng/message/UmengDownloadResourceService;

    invoke-direct {v2, p1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "body"

    .line 207
    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 208
    iget-object v1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->a:Lcom/umeng/message/entity/UMessage;

    iget-object v1, v1, Lcom/umeng/message/entity/UMessage;->message_id:Ljava/lang/String;

    const-string v3, "id"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 209
    iget-object v1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->a:Lcom/umeng/message/entity/UMessage;

    iget-object v1, v1, Lcom/umeng/message/entity/UMessage;->task_id:Ljava/lang/String;

    const-string v3, "task_id"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "operation"

    .line 210
    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 211
    iget v0, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->c:I

    const-string v1, "retry"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 212
    const-class v0, Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {p1, v0, v2}, Lcom/umeng/message/service/UMJobIntentService;->enqueueWork(Landroid/content/Context;Ljava/lang/Class;Landroid/content/Intent;)V

    :catchall_0
    :cond_2
    :goto_1
    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 9

    .line 225
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 231
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v3

    .line 232
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 233
    iget-object v5, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->a:Lcom/umeng/message/entity/UMessage;

    invoke-static {v3, v5}, Lcom/umeng/message/UmengDownloadResourceService;->getMessageResourceFolder(Landroid/content/Context;Lcom/umeng/message/entity/UMessage;)Ljava/lang/String;

    move-result-object v3

    .line 234
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".tmp"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v3, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v4, :cond_1

    .line 264
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {p1, v0}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;Ljava/io/Closeable;)V

    .line 265
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {p1, v0}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;Ljava/io/Closeable;)V

    return v1

    .line 239
    :cond_1
    :try_start_1
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 240
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    .line 242
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 244
    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 246
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 248
    :cond_3
    new-instance v3, Ljava/net/URI;

    invoke-direct {v3, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URI;->toASCIIString()Ljava/lang/String;

    move-result-object p1

    .line 249
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 250
    :try_start_2
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/16 v0, 0x2800

    :try_start_3
    new-array v0, v0, [B

    .line 254
    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4

    .line 255
    invoke-virtual {v3, v0, v2, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 259
    :cond_4
    invoke-virtual {v5, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 264
    iget-object v0, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {v0, p1}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;Ljava/io/Closeable;)V

    .line 265
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {p1, v3}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;Ljava/io/Closeable;)V

    return v1

    :catchall_0
    move-exception v0

    move-object v8, v0

    move-object v0, p1

    move-object p1, v8

    goto :goto_2

    :catch_0
    move-exception v0

    move-object v8, v0

    move-object v0, p1

    move-object p1, v8

    goto :goto_1

    :catchall_1
    move-exception v1

    move-object v3, v0

    move-object v0, p1

    move-object p1, v1

    goto :goto_2

    :catch_1
    move-exception v3

    move-object v8, v0

    move-object v0, p1

    move-object p1, v3

    move-object v3, v8

    goto :goto_1

    :catchall_2
    move-exception p1

    move-object v3, v0

    goto :goto_2

    :catch_2
    move-exception p1

    move-object v3, v0

    :goto_1
    :try_start_4
    const-string v4, "DownloadResourceService"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "download err:"

    aput-object v6, v5, v2

    .line 262
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v1

    invoke-static {v4, v5}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 264
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {p1, v0}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;Ljava/io/Closeable;)V

    .line 265
    iget-object p1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {p1, v3}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;Ljava/io/Closeable;)V

    return v2

    :catchall_3
    move-exception p1

    .line 264
    :goto_2
    iget-object v1, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {v1, v0}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;Ljava/io/Closeable;)V

    .line 265
    iget-object v0, p0, Lcom/umeng/message/UmengDownloadResourceService$a;->d:Lcom/umeng/message/UmengDownloadResourceService;

    invoke-static {v0, v3}, Lcom/umeng/message/UmengDownloadResourceService;->a(Lcom/umeng/message/UmengDownloadResourceService;Ljava/io/Closeable;)V

    .line 266
    throw p1
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 156
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/umeng/message/UmengDownloadResourceService$a;->a([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 156
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/umeng/message/UmengDownloadResourceService$a;->a(Ljava/lang/Boolean;)V

    return-void
.end method
