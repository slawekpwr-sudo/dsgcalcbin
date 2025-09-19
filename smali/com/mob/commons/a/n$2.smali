.class Lcom/mob/commons/a/n$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/n;->b(Lcom/mob/tools/utils/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/utils/b;

.field final synthetic b:Lcom/mob/commons/a/n;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/n;Lcom/mob/tools/utils/b;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mob/commons/a/n$2;->b:Lcom/mob/commons/a/n;

    iput-object p2, p0, Lcom/mob/commons/a/n$2;->a:Lcom/mob/tools/utils/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 13

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    .line 84
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 85
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getQemuKernel()Ljava/lang/String;

    move-result-object v3

    .line 86
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 90
    :try_start_0
    new-instance v6, Ljava/io/File;

    const-string v7, "037nJhjfmhjMkh)fhGniWfkhg+ni-fkhgDe!fjfh^fiiCgf;eCfjfeBh.hgfiggfjfg!hQfhfihfhjgf"

    invoke-static {v7}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 91
    new-instance v7, Ljava/io/File;

    const-string v8, "015n?hjfmhj3nOfgSh5fhfifj-k fl3feh"

    invoke-static {v8}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 92
    new-instance v8, Ljava/io/File;

    const-string v9, "022n+hjfmhj*khZfh[n6hgfkAgn3fgOh]fhfijkKlUflgf-lDhj"

    invoke-static {v9}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 93
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_1

    :cond_0
    const/4 v6, 0x1

    goto :goto_0

    :catchall_0
    move-exception v6

    .line 95
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v7

    invoke-virtual {v7, v6}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_1
    const/4 v6, 0x0

    .line 97
    :goto_0
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 101
    :try_start_1
    new-instance v7, Ljava/io/File;

    const-string v8, "014n!feNh ffDn1fgIh\'fhfifjPlEfkZlh"

    invoke-static {v8}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 102
    new-instance v8, Ljava/io/File;

    const-string v9, "017nAfe0h\'ffUn7hjgf]e-fnThknPfgMh.fhfife"

    invoke-static {v9}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 103
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v7, :cond_3

    :cond_2
    const/4 v7, 0x1

    goto :goto_1

    :catchall_1
    move-exception v7

    .line 105
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_3
    const/4 v7, 0x0

    .line 107
    :goto_1
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 111
    :try_start_2
    new-instance v8, Ljava/io/File;

    const-string v9, "021nFfe fkfn]hg2i$fiPh hjNkfeVfnhjhf]l[flgf2l"

    invoke-static {v9}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-eqz v8, :cond_4

    const/4 v8, 0x1

    goto :goto_2

    :cond_4
    const/4 v8, 0x0

    :goto_2
    if-nez v8, :cond_6

    .line 112
    :try_start_3
    new-instance v9, Ljava/io/File;

    const-string v10, "040nHfh-gknl$fl@hWhgfiZg?fe>ihAfeYfllIhj5n*hg,iRfi6h]hjYkfeEfnhjhfElKflgf9lNhfgfflfkgg"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_3

    :cond_5
    const/4 v8, 0x0

    goto :goto_4

    :catchall_2
    move-exception v0

    move v10, v8

    goto/16 :goto_6

    :cond_6
    :goto_3
    const/4 v8, 0x1

    :goto_4
    const/16 v9, 0xf

    new-array v9, v9, [Ljava/lang/String;

    const-string v10, "022e+gffhhfhg=i[fiVhUhjPkfe8fnhjhfXfll$fhFfPfl_k"

    .line 113
    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v5

    const-string v10, "034eRgffhhfhgAi(fi;h3hj:kfe1fnhjhfhkhjQkXijgffhfhQfgOfeikflgf2eh=hjhjgffl"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v4

    const-string v10, "019e7gffhhfhgGiCfi4hGhj.kfeQfnhjhf9jhil"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/4 v0, 0x3

    const-string v10, "019eSgffhhfhg i fi[hLhjRkfeFfnhjhf;j*gffh0h"

    .line 114
    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/4 v0, 0x4

    const-string v10, "018e9gffhhfhg!iSfiZhIhj@kfe;fnhjhfhjinJl"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/4 v0, 0x5

    const-string v10, "024eBgffhhfhgGi1fiKh2hj>kfeSfnhjhfhjVhf!fl6ejfll"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/4 v0, 0x6

    const-string v10, "030e7gffhhfhgViRfiZh3hjHkfe9fnhjhf:feehih(flgffhRhkhCflfifk"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/4 v0, 0x7

    const-string v10, "024eDgffhhfhg<iZfiXhDhj1kfe8fnhjhfDfllEghfk4gWfeVhYfl"

    .line 115
    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/16 v0, 0x8

    const-string v10, "022e]gffhhfhg3i_fi1hNhj@kfeVfnhjhfWfllPfhXfTfl8k"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/16 v0, 0x9

    const-string v10, "026e)gffhhfhgSi:fi9h1hjRkfeTfnhjhf]fll^hjQhkk?fk\'g2gghj"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/16 v0, 0xa

    const-string v10, "034eCgffhhfhgNi*fi@hGhj-kfeFfnhjhfhkhj$k%ijgffhfh\'fgYfeikflgfZeh-hjhjgffl"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/16 v0, 0xb

    const-string v10, "024eJgffhhfhgTiSfi@hThj8kfeYfnhjhfhghj=k]ghgfPi.feEhBfl"

    .line 116
    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/16 v0, 0xc

    const-string v10, "020eTgffhhfhgGiDfiIhKhjTkfe.fnhjhfhj4hk]fi.l"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/16 v0, 0xd

    const-string v10, "024eBgffhhfhg9i>fiGhZhj:kfe fnhjhfhj.l]gf_kiFfkggGjk"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    const/16 v0, 0xe

    const-string v10, "020e9gffhhf8fg_feflgfiiilhffffh0e[gfRg=ghfkgg"

    invoke-static {v10}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v0

    .line 117
    array-length v0, v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move v10, v8

    const/4 v8, 0x0

    :goto_5
    if-ge v8, v0, :cond_8

    :try_start_4
    aget-object v11, v9, v8

    .line 118
    iget-object v12, p0, Lcom/mob/commons/a/n$2;->b:Lcom/mob/commons/a/n;

    invoke-static {v12, v11}, Lcom/mob/commons/a/n;->a(Lcom/mob/commons/a/n;Ljava/lang/String;)Z

    move-result v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    or-int/2addr v10, v11

    if-eqz v10, :cond_7

    goto :goto_7

    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :catchall_3
    move-exception v0

    goto :goto_6

    :catchall_4
    move-exception v0

    const/4 v10, 0x0

    .line 124
    :goto_6
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v8

    invoke-virtual {v8, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 126
    :cond_8
    :goto_7
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 128
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getTTYDriversInfo()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 129
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_a

    .line 130
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/ArrayList;

    if-eqz v9, :cond_9

    .line 131
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_9

    .line 132
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_8
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 133
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 138
    :cond_a
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCPUInfo()Ljava/util/HashMap;

    move-result-object p1

    .line 139
    invoke-static {p1}, Lcom/mob/tools/utils/HashonHelper;->fromHashMap(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    const-string v9, "010Vfg1hDfhfijlThZflLghi"

    .line 142
    invoke-static {v9}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "013;fgTh$fhfihnfkSih)iggefkhj4k"

    .line 143
    invoke-static {v3}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v8, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "0127fgHh3fhfihmYhHffiggefkhj1k"

    .line 144
    invoke-static {v3}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v8, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "019[hgAi3fi+h glYkfeBfnhjhnfk ihZiggefkhj=k"

    .line 145
    invoke-static {v3}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v8, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "010kk-fmhmflfkff3h?flhj"

    .line 146
    invoke-static {v3}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "007elCfigk.gIghgf"

    .line 147
    invoke-static {v0}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v5

    aput-object v8, v1, v4

    .line 150
    iget-object p1, p0, Lcom/mob/commons/a/n$2;->a:Lcom/mob/tools/utils/b;

    invoke-virtual {p1, v1}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    return-void
.end method
