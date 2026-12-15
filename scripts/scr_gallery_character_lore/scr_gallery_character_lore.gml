function scr_gallery_character_lore(_character, _arc)
{
    var _lore = [];

    switch (_character)
    {
        // ========================================
        // BASKARA
        // ========================================

        case 0:

            if (_arc >= 1)
            {
                array_push(_lore,
                    "Baskara adalah seorang pria berusia 45 tahun yang terbangun di sebuah lorong rumah susun yang terasa familiar, tetapi asing dalam kesunyiannya. Tanpa memahami apa yang sedang terjadi, ia mulai menyusuri lorong tersebut, mengikuti suara yang mengingatkannya pada seseorang yang berharga."
                );
            }

            if (_arc >= 2)
            {
                array_push(_lore,
                    "Di balik kepribadiannya yang serius, perfeksionis, dan tertutup, Baskara merupakan seorang ayah yang menyayangi putri tunggalnya, Nada. Kenangan sederhana bersama putrinya menjadi bagian paling berharga dalam kehidupannya."
                );
            }

            if (_arc >= 3)
            {
                array_push(_lore,
                    "Baskara bekerja sebagai pembuat dan teknisi jam tangan. Ia menghabiskan sebagian besar waktunya memperbaiki jam, tanpa menyadari bahwa kesibukannya perlahan merenggut kesempatan untuk menghabiskan waktu bersama Nada."
                );
            }

            if (_arc >= 4)
            {
                array_push(_lore,
                    "Terlalu fokus pada pekerjaannya, Baskara mengabaikan tanda kebocoran gas di rumahnya. Kelalaian tersebut menjadi awal dari sebuah tragedi kebakaran yang merenggut nyawa putrinya dan meninggalkan luka mendalam dalam dirinya."
                );
            }

            if (_arc >= 5)
            {
                array_push(_lore,
                    "Kehilangan Nada membuat Baskara tenggelam dalam penyesalan hingga kesadarannya terperangkap di The Fracture. Setelah menghadapi ketakutan dan rasa bersalahnya sendiri, ia akhirnya memahami bahwa masa lalu tidak dapat diubah. Menerima kepergian Nada bukan berarti melupakannya, melainkan menemukan keberanian untuk melanjutkan hidup."
                );
            }

        break;

        // ========================================
        // NADA
        // ========================================

        case 1:

            if (_arc >= 1)
            {
                array_push(_lore,
                    "Sebuah suara anak perempuan terdengar di tengah kesunyian lorong. Suara yang begitu familiar bagi Baskara, seolah memanggilnya untuk menemukan kembali sesuatu yang telah lama hilang."
                );
            }

            if (_arc >= 2)
            {
                array_push(_lore,
                    "Nada adalah putri tunggal Baskara yang berusia 9 tahun. Ia merupakan anak yang ceria, polos, dan penuh rasa ingin tahu. Baginya, kebahagiaan dapat ditemukan dalam hal-hal sederhana, terutama ketika menghabiskan waktu bersama ayahnya."
                );
            }

            if (_arc >= 3)
            {
                array_push(_lore,
                    "Di tengah kesibukan ayahnya memperbaiki jam, Nada hanya menginginkan sesuatu yang sederhana, yaitu waktu untuk bersama. Momen-momen kecil yang pernah mereka lalui kini menjadi kenangan yang tidak dapat terulang kembali."
                );
            }

            if (_arc >= 4)
            {
                array_push(_lore,
                    "Ketika listrik padam, Nada menyalakan sebuah lilin tanpa mengetahui adanya kebocoran gas. Kebakaran pun terjadi. Meskipun berhasil dievakuasi, Nada mengembuskan napas terakhirnya dalam perjalanan menuju rumah sakit."
                );
            }

            if (_arc >= 5)
            {
                array_push(_lore,
                    "Sosok Nada yang hadir di The Fracture merupakan manifestasi dari ingatan dan kerinduan Baskara terhadap putrinya. Meskipun Nada tidak akan pernah kembali, kenangan tentang dirinya akan tetap hidup dalam hati sang ayah."
                );
            }

        break;

        // ========================================
        // THE ASH
        // ========================================

        case 2:

            if (_arc >= 1)
            {
                array_push(_lore,
                    "The Ash merupakan entitas misterius yang terbentuk dari abu dan asap hitam. Tubuhnya menyerupai manusia dengan bentuk yang tidak sempurna. Meskipun hanya berdiri diam, panas dari tubuhnya mampu melukai siapa pun yang menyentuhnya."
                );
            }

            if (_arc >= 2)
            {
                array_push(_lore,
                    "Sosok yang sebelumnya hanya berdiri diam kini mulai bergerak mengejar Baskara. Keberadaannya mengubah kesunyian lorong menjadi ancaman yang terus membayangi setiap langkah perjalanan Baskara."
                );
            }

            if (_arc >= 4)
            {
                array_push(_lore,
                    "Di tengah kobaran api dan asap yang menyelimuti rumah susun, The Ash menunjukkan perilaku yang semakin agresif. Keberadaannya merupakan manifestasi dari ketakutan Baskara terhadap tragedi kebakaran yang merenggut nyawa Nada."
                );
            }

            if (_arc >= 5)
            {
                array_push(_lore,
                    "The Ash bukan sekadar entitas yang menghuni The Fracture, melainkan bagian dari trauma Baskara. Menghadapinya merupakan bagian dari perjalanan Baskara untuk berdamai dengan ketakutan yang selama ini menghantuinya."
                );
            }

        break;

        // ========================================
        // THE GUILT
        // ========================================

        case 3:

            if (_arc >= 5)
            {
                array_push(_lore,
                    "The Guilt merupakan manifestasi terdalam dari rasa bersalah, kebencian terhadap diri sendiri, dan penyesalan Baskara atas kematian Nada. Berwujud bayangan gelap yang menyerupai dirinya, The Guilt mencerminkan sisi Baskara yang terus menolak kenyataan dan terperangkap dalam masa lalu. Pertarungan melawannya bukan sekadar perjuangan untuk bertahan hidup, melainkan sebuah konfrontasi dengan dirinya sendiri. Kekalahannya menandai awal penerimaan Baskara bahwa waktu tidak dapat diputar kembali, tetapi kehidupan masih dapat dilanjutkan."
                );
            }

        break;
    }

    return _lore;
}