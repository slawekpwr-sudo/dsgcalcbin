.class Lcom/mob/commons/h$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/h;->a(I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:[Z

.field final synthetic c:Lcom/mob/commons/h;


# direct methods
.method constructor <init>(Lcom/mob/commons/h;I[Z)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/mob/commons/h$1;->c:Lcom/mob/commons/h;

    iput p2, p0, Lcom/mob/commons/h$1;->a:I

    iput-object p3, p0, Lcom/mob/commons/h$1;->b:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 3

    .line 216
    iget v0, p0, Lcom/mob/commons/h$1;->a:I

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    const/4 v2, 0x1

    if-eq v0, v2, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/4 v2, 0x3

    if-eq v0, v2, :cond_2

    const/4 v2, 0x4

    if-eq v0, v2, :cond_1

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    goto/16 :goto_0

    .line 249
    :cond_0
    iget-object v0, p0, Lcom/mob/commons/h$1;->b:[Z

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->cx()Z

    move-result p1

    aput-boolean p1, v0, v1

    .line 250
    iget-object p1, p0, Lcom/mob/commons/h$1;->c:Lcom/mob/commons/h;

    invoke-static {p1}, Lcom/mob/commons/h;->a(Lcom/mob/commons/h;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    const-string v0, "002Bec;j"

    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/mob/commons/h$1;->b:[Z

    aget-boolean v1, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 243
    :cond_1
    iget-object v0, p0, Lcom/mob/commons/h$1;->b:[Z

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->isRooted()Z

    move-result p1

    aput-boolean p1, v0, v1

    .line 244
    iget-object p1, p0, Lcom/mob/commons/h$1;->c:Lcom/mob/commons/h;

    invoke-static {p1}, Lcom/mob/commons/h;->a(Lcom/mob/commons/h;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    const-string v0, "002RdjSi"

    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/mob/commons/h$1;->b:[Z

    aget-boolean v1, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 237
    :cond_2
    iget-object v0, p0, Lcom/mob/commons/h$1;->b:[Z

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->isWifiProxy()Z

    move-result p1

    aput-boolean p1, v0, v1

    .line 238
    iget-object p1, p0, Lcom/mob/commons/h$1;->c:Lcom/mob/commons/h;

    invoke-static {p1}, Lcom/mob/commons/h;->a(Lcom/mob/commons/h;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    const-string v0, "002Uff6j"

    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/mob/commons/h$1;->b:[Z

    aget-boolean v1, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 231
    :cond_3
    iget-object v0, p0, Lcom/mob/commons/h$1;->b:[Z

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->vpn()Z

    move-result p1

    aput-boolean p1, v0, v1

    .line 232
    iget-object p1, p0, Lcom/mob/commons/h$1;->c:Lcom/mob/commons/h;

    invoke-static {p1}, Lcom/mob/commons/h;->a(Lcom/mob/commons/h;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    const-string v0, "002Fdd0j"

    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/mob/commons/h$1;->b:[Z

    aget-boolean v1, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 225
    :cond_4
    iget-object v0, p0, Lcom/mob/commons/h$1;->b:[Z

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->usbEnable()Z

    move-result p1

    aput-boolean p1, v0, v1

    .line 226
    iget-object p1, p0, Lcom/mob/commons/h$1;->c:Lcom/mob/commons/h;

    invoke-static {p1}, Lcom/mob/commons/h;->a(Lcom/mob/commons/h;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    const-string v0, "002Jdgdc"

    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/mob/commons/h$1;->b:[Z

    aget-boolean v1, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 219
    :cond_5
    iget-object v0, p0, Lcom/mob/commons/h$1;->b:[Z

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->checkUA()Z

    move-result p1

    aput-boolean p1, v0, v1

    .line 220
    iget-object p1, p0, Lcom/mob/commons/h$1;->c:Lcom/mob/commons/h;

    invoke-static {p1}, Lcom/mob/commons/h;->a(Lcom/mob/commons/h;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    const-string v0, "002%dgZc"

    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/mob/commons/h$1;->b:[Z

    aget-boolean v1, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method
