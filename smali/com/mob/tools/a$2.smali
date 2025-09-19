.class Lcom/mob/tools/a$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/a;->a(Lcom/mob/tools/a$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:[Ljava/io/File;

.field final synthetic b:Lcom/mob/tools/a$a;

.field final synthetic c:Lcom/mob/tools/a;


# direct methods
.method constructor <init>(Lcom/mob/tools/a;[Ljava/io/File;Lcom/mob/tools/a$a;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/mob/tools/a$2;->c:Lcom/mob/tools/a;

    iput-object p2, p0, Lcom/mob/tools/a$2;->a:[Ljava/io/File;

    iput-object p3, p0, Lcom/mob/tools/a$2;->b:Lcom/mob/tools/a$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 13

    .line 169
    iget-object v0, p0, Lcom/mob/tools/a$2;->a:[Ljava/io/File;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    .line 170
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 171
    iget-object v6, p0, Lcom/mob/tools/a$2;->c:Lcom/mob/tools/a;

    invoke-static {v6, v5}, Lcom/mob/tools/a;->a(Lcom/mob/tools/a;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_4

    :cond_0
    const/4 v6, 0x0

    const/4 v7, 0x1

    .line 178
    :try_start_0
    new-instance v8, Ljava/io/FileReader;

    invoke-direct {v8, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 179
    :try_start_1
    new-instance v9, Ljava/io/BufferedReader;

    invoke-direct {v9, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 181
    :goto_1
    :try_start_2
    invoke-virtual {v9}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 182
    iget-object v10, p0, Lcom/mob/tools/a$2;->b:Lcom/mob/tools/a$a;

    new-instance v11, Ljava/lang/String;

    const/4 v12, 0x2

    invoke-static {v6, v12}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    const-string/jumbo v12, "utf-8"

    invoke-direct {v11, v6, v12}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-interface {v10, v11}, Lcom/mob/tools/a$a;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 184
    :cond_1
    iget-object v6, p0, Lcom/mob/tools/a$2;->b:Lcom/mob/tools/a$a;

    invoke-interface {v6, p1}, Lcom/mob/tools/a$a;->a(Lcom/mob/tools/utils/DH$DHResponse;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 185
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    new-array v4, v7, [Ljava/io/Closeable;

    aput-object v9, v4, v2

    .line 190
    invoke-static {v4}, Lcom/mob/tools/utils/ResHelper;->closeIOs([Ljava/io/Closeable;)V

    new-array v4, v7, [Ljava/io/Closeable;

    aput-object v8, v4, v2

    .line 191
    invoke-static {v4}, Lcom/mob/tools/utils/ResHelper;->closeIOs([Ljava/io/Closeable;)V

    goto :goto_3

    :catchall_0
    move-exception v4

    goto :goto_2

    :catchall_1
    move-exception v4

    move-object v9, v6

    goto :goto_2

    :catchall_2
    move-exception v4

    move-object v8, v6

    move-object v9, v8

    .line 188
    :goto_2
    :try_start_3
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v6

    invoke-virtual {v6, v4}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    new-array v4, v7, [Ljava/io/Closeable;

    aput-object v9, v4, v2

    .line 190
    invoke-static {v4}, Lcom/mob/tools/utils/ResHelper;->closeIOs([Ljava/io/Closeable;)V

    new-array v4, v7, [Ljava/io/Closeable;

    aput-object v8, v4, v2

    .line 191
    invoke-static {v4}, Lcom/mob/tools/utils/ResHelper;->closeIOs([Ljava/io/Closeable;)V

    .line 193
    :goto_3
    iget-object v4, p0, Lcom/mob/tools/a$2;->c:Lcom/mob/tools/a;

    invoke-static {v4, v5}, Lcom/mob/tools/a;->b(Lcom/mob/tools/a;Ljava/lang/String;)V

    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_3
    move-exception p1

    new-array v0, v7, [Ljava/io/Closeable;

    aput-object v9, v0, v2

    .line 190
    invoke-static {v0}, Lcom/mob/tools/utils/ResHelper;->closeIOs([Ljava/io/Closeable;)V

    new-array v0, v7, [Ljava/io/Closeable;

    aput-object v8, v0, v2

    .line 191
    invoke-static {v0}, Lcom/mob/tools/utils/ResHelper;->closeIOs([Ljava/io/Closeable;)V

    .line 193
    iget-object v0, p0, Lcom/mob/tools/a$2;->c:Lcom/mob/tools/a;

    invoke-static {v0, v5}, Lcom/mob/tools/a;->b(Lcom/mob/tools/a;Ljava/lang/String;)V

    .line 194
    throw p1

    :cond_3
    return-void
.end method
