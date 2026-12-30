.class public Lcom/hltz/classreminder/ChaoxingClient;
.super Ljava/lang/Object;
.source "ChaoxingClient.java"


# static fields
.field private static final AES_KEY:Ljava/lang/String; = "u2oh6Vu^HWe4_AES"



.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36"




# direct methods
.method public constructor <init>()V
    .locals 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/net/CookieManager;

    const/4 v1, 0x0

    sget-object v2, Ljava/net/CookiePolicy;->ACCEPT_ALL:Ljava/net/CookiePolicy;

    invoke-direct {v0, v1, v2}, Ljava/net/CookieManager;-><init>(Ljava/net/CookieStore;Ljava/net/CookiePolicy;)V

    .line 42
    invoke-static {v0}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V

    .line 43
    return-void
.end method

.method private static aes(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    const-string v0, "AES/CBC/PKCS5Padding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 214
    const-string v1, "u2oh6Vu^HWe4_AES"

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 215
    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    const-string v4, "AES"

    invoke-direct {v3, v1, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 216
    new-instance v4, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v4, v1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 217
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v3, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 218
    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    .line 219
    const/4 v0, 0x2

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static extract(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 203
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 204
    if-gez v0, :cond_0

    const-string p0, ""

    return-object p0

    .line 205
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 206
    const/16 p1, 0xd

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 207
    if-gez p1, :cond_1

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 208
    :cond_1
    if-gez p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    .line 209
    :cond_2
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 224
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 225
    const/16 p1, 0x3a98

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 226
    const/16 p1, 0x61a8

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 227
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 228
    const-string p1, "User-Agent"

    const-string v0, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    const-string p1, "Accept-Language"

    const-string v0, "zh-CN,zh;q=0.9"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    return-object p0
.end method

.method private static readAll(Ljava/net/HttpURLConnection;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 236
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 239
    goto :goto_0

    .line 237
    :catch_0
    move-exception v0

    .line 238
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0

    .line 240
    :goto_0
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 241
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 242
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 244
    :goto_1
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 245
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 246
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public checkStatus(Lcom/hltz/classreminder/Assignment;)Lcom/hltz/classreminder/Assignment;
    .locals 12

    .line 128
    iget-object v0, p1, Lcom/hltz/classreminder/Assignment;->workUrl:Ljava/lang/String;

    const-string v1, "\u672a\u5b8c\u6210"

    if-eqz v0, :cond_14

    iget-object v0, p1, Lcom/hltz/classreminder/Assignment;->workUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_e

    .line 133
    :cond_0
    nop

    .line 134
    nop

    .line 135
    const/4 v0, 0x0

    const-string v2, ""

    move v3, v0

    move-object v4, v2

    move-object v5, v4

    :goto_0
    const/4 v6, 0x3

    const/16 v7, 0x3a98

    const-string v8, "antispider"

    const-string v9, "\u63d0\u793a\u9875\u9762"

    const/4 v10, 0x1

    if-ge v3, v6, :cond_6

    .line 137
    :try_start_0
    iget-object v4, p1, Lcom/hltz/classreminder/Assignment;->workUrl:Ljava/lang/String;

    const-string v6, "GET"

    invoke-static {v4, v6}, Lcom/hltz/classreminder/ChaoxingClient;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v4

    .line 138
    const-string v6, "Referer"

    const-string v11, "https://i.chaoxing.com"

    invoke-virtual {v4, v6, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    invoke-static {v4}, Lcom/hltz/classreminder/ChaoxingClient;->readAll(Ljava/net/HttpURLConnection;)Ljava/lang/String;

    move-result-object v6

    .line 140
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v11

    if-nez v11, :cond_1

    move-object v5, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v11

    invoke-virtual {v11}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v5

    .line 141
    :goto_1
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 144
    goto :goto_2

    .line 142
    :catch_0
    move-exception v4

    .line 143
    move-object v6, v2

    .line 145
    :goto_2
    if-nez v6, :cond_2

    move-object v4, v2

    goto :goto_3

    :cond_2
    move-object v4, v6

    .line 146
    :goto_3
    :try_start_1
    invoke-virtual {v4, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    if-ge v6, v7, :cond_3

    goto :goto_4

    :cond_3
    move v6, v0

    goto :goto_5

    :cond_4
    :goto_4
    move v6, v10

    .line 147
    :goto_5
    if-nez v6, :cond_5

    goto :goto_8

    .line 149
    :cond_5
    const-wide/16 v6, 0x5dc

    :try_start_2
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 150
    :goto_6
    goto :goto_7

    :catch_1
    move-exception v6

    goto :goto_6

    .line 135
    :goto_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 152
    :cond_6
    :goto_8
    if-nez v4, :cond_7

    goto :goto_9

    :cond_7
    move-object v2, v4

    .line 155
    :goto_9
    :try_start_3
    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {v2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, v7, :cond_8

    goto/16 :goto_c

    .line 161
    :cond_8
    const-string v0, "\u6253\u56de\u7406\u7531"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "\u6253\u56de\u91cd\u505a"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_b

    .line 170
    :cond_9
    const-string v0, "resultNum"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    const-string v3, "\u5df2\u5b8c\u6210"

    if-nez v0, :cond_e

    :try_start_4
    const-string v0, "\u6211\u7684\u7b54\u6848"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "\u6b63\u786e\u7b54\u6848"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_a

    .line 178
    :cond_a
    const-string v0, "\u6682\u65f6\u4fdd\u5b58"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 179
    iput-object v1, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 180
    return-object p1

    .line 184
    :cond_b
    const-string v0, "\u63d0\u4ea4\u65f6\u95f4"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 185
    iput-object v3, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 186
    return-object p1

    .line 190
    :cond_c
    const-string v0, "/dowork"

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 191
    iput-object v3, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 192
    return-object p1

    .line 195
    :cond_d
    iput-object v1, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 198
    goto :goto_d

    .line 171
    :cond_e
    :goto_a
    iput-object v3, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 172
    const-string v0, "resultNum\"[^>]*>\\s*<i[^>]*>([^<]*)</i>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 173
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/hltz/classreminder/Assignment;->score:Ljava/lang/String;

    .line 174
    :cond_f
    return-object p1

    .line 162
    :cond_10
    :goto_b
    const-string v0, "\u5df2\u6253\u56de"

    iput-object v0, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 163
    const-string v0, "\u6253\u56de\u7406\u7531\uff1a?</h2>\\s*<p[^>]*>([^<]*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 164
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_11

    const-string v0, "\u6253\u56de\u7406\u7531\uff1a?([^<]{1,80})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 165
    :cond_11
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/hltz/classreminder/Assignment;->reason:Ljava/lang/String;

    .line 166
    :cond_12
    return-object p1

    .line 156
    :cond_13
    :goto_c
    iput-object v1, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 157
    return-object p1

    .line 196
    :catch_2
    move-exception v0

    .line 197
    iput-object v1, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 199
    :goto_d
    return-object p1

    .line 129
    :cond_14
    :goto_e
    iget-object v0, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    iput-object v1, p1, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 130
    :cond_15
    return-object p1
.end method

.method public fetchAssignments()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/hltz/classreminder/Assignment;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    const-string v0, "https://i.chaoxing.com/base"

    const-string v1, "GET"

    invoke-static {v0, v1}, Lcom/hltz/classreminder/ChaoxingClient;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 71
    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingClient;->readAll(Ljava/net/HttpURLConnection;)Ljava/lang/String;

    .line 72
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 74
    nop

    .line 76
    const-string v0, "https://notice.chaoxing.com/pc/notice/getNoticeList"

    const-string v1, "POST"

    invoke-static {v0, v1}, Lcom/hltz/classreminder/ChaoxingClient;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 77
    const-string v1, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    const-string v1, "X-Requested-With"

    const-string v2, "XMLHttpRequest"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 80
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 81
    const-string v2, "UTF-8"

    const-string v3, "type=2&notice_type=&lastValue=&sort=&folderUUID=&kw=&startTime=&endTime=&gKw=&gName=&year=&tag=&fidsCode=&queryFolderNoticePrevYear=&filterSenderPuids=&filterTags="

    invoke-virtual {v3, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 82
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 83
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 84
    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingClient;->readAll(Ljava/net/HttpURLConnection;)Ljava/lang/String;

    move-result-object v1

    .line 85
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 88
    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_4

    .line 90
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 91
    const-string v1, "notices"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 92
    if-nez v1, :cond_1

    return-object v0

    .line 93
    :cond_1
    const-string v2, "list"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 94
    if-nez v1, :cond_2

    return-object v0

    .line 96
    :cond_2
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_9

    .line 97
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 98
    if-nez v4, :cond_3

    goto/16 :goto_3

    .line 99
    :cond_3
    const-string v5, "content"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 100
    const-string v7, "\u4f5c\u4e1a\u540d\u79f0"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_3

    .line 102
    :cond_4
    new-instance v7, Lcom/hltz/classreminder/Assignment;

    invoke-direct {v7}, Lcom/hltz/classreminder/Assignment;-><init>()V

    .line 103
    const-string v8, "idCode"

    invoke-virtual {v4, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/hltz/classreminder/Assignment;->idCode:Ljava/lang/String;

    .line 104
    const-string v8, "completeTime"

    invoke-virtual {v4, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/hltz/classreminder/Assignment;->time:Ljava/lang/String;

    .line 105
    const-string v8, "\u8bfe\u7a0b\u540d\u79f0\uff1a"

    invoke-static {v5, v8}, Lcom/hltz/classreminder/ChaoxingClient;->extract(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/hltz/classreminder/Assignment;->course:Ljava/lang/String;

    .line 106
    const-string v8, "\u4f5c\u4e1a\u540d\u79f0\uff1a"

    invoke-static {v5, v8}, Lcom/hltz/classreminder/ChaoxingClient;->extract(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/hltz/classreminder/Assignment;->title:Ljava/lang/String;

    .line 107
    const-string v8, "\u6253\u56de\u7406\u7531\uff1a"

    invoke-static {v5, v8}, Lcom/hltz/classreminder/ChaoxingClient;->extract(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/hltz/classreminder/Assignment;->reason:Ljava/lang/String;

    .line 108
    const-string v8, "\u6253\u56de"

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "\u5df2\u6253\u56de"

    iput-object v5, v7, Lcom/hltz/classreminder/Assignment;->status:Ljava/lang/String;

    .line 110
    :cond_5
    const-string v5, "attachment"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 111
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    .line 113
    :try_start_0
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_7

    .line 115
    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 116
    if-nez v4, :cond_6

    const/4 v4, 0x0

    goto :goto_1

    :cond_6
    const-string v5, "att_web"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 117
    :goto_1
    if-eqz v4, :cond_7

    const-string v5, "url"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v7, Lcom/hltz/classreminder/Assignment;->workUrl:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 119
    :catch_0
    move-exception v4

    :cond_7
    :goto_2
    nop

    .line 121
    :cond_8
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 123
    :cond_9
    return-object v0

    .line 88
    :cond_a
    :goto_4
    return-object v0
.end method

.method public login(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    const-string v0, "https://passport2.chaoxing.com/login?fid=&refer=https%3A%2F%2Fi.chaoxing.com"

    const-string v1, "GET"

    invoke-static {v0, v1}, Lcom/hltz/classreminder/ChaoxingClient;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 47
    invoke-static {v0}, Lcom/hltz/classreminder/ChaoxingClient;->readAll(Ljava/net/HttpURLConnection;)Ljava/lang/String;

    .line 48
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fid=-1&uname="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 51
    invoke-static {p1}, Lcom/hltz/classreminder/ChaoxingClient;->aes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "&password="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 52
    invoke-static {p2}, Lcom/hltz/classreminder/ChaoxingClient;->aes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "&refer="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 53
    const-string p2, "https://i.chaoxing.com"

    invoke-static {p2, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "&t=true&forbidotherlogin=0&validate=&doubleFactorLogin=0&independentId=0&independentNameId="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 56
    const-string p2, "https://passport2.chaoxing.com/fanyalogin"

    const-string v0, "POST"

    invoke-static {p2, v0}, Lcom/hltz/classreminder/ChaoxingClient;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p2

    .line 57
    const-string v0, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    invoke-virtual {p2, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 59
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 60
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 61
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 62
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 63
    invoke-static {p2}, Lcom/hltz/classreminder/ChaoxingClient;->readAll(Ljava/net/HttpURLConnection;)Ljava/lang/String;

    move-result-object p1

    .line 64
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 65
    if-eqz p1, :cond_0

    const-string p2, "\"status\":true"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

